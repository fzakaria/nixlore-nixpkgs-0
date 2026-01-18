From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] python2Packages.buildPythonPackage: remove ineffective outputs cleanAttrs
Date: Sun, 18 Jan 2026 20:40:10 +0000
Message-ID: <481423.patch.66e45249897c@nixpkgs.nixlore.dev>
In-Reply-To: <481423@nixpkgs.nixlore.dev>
References: <481423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481423/commits/66e45249897c1e19833504581f170f43834d4e9c
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Port to python2/mk-python-derivation.nix commit bc122a602a1c
("python3Packages.buildPythonPackage:
remove ineffective outputs cleanAttrs").
---
 .../interpreters/python/python2/mk-python-derivation.nix         | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/interpreters/python/python2/mk-python-derivation.nix b/pkgs/development/interpreters/python/python2/mk-python-derivation.nix
index e5dd2546643b..f8910bc78002 100644
--- a/pkgs/development/interpreters/python/python2/mk-python-derivation.nix
+++ b/pkgs/development/interpreters/python/python2/mk-python-derivation.nix
@@ -187,7 +187,6 @@ let
         "catchConflicts"
         "format"
         "disabledTestPaths"
-        "outputs"
       ])
       // {
 
