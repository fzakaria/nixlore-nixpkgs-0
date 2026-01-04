From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/11] python2Packages.buildPythonPackage: remove ineffective outputs cleanAttrs
Date: Sun, 04 Jan 2026 20:57:38 +0000
Message-ID: <476950.patch.96986958c794@nixpkgs.nixlore.dev>
In-Reply-To: <476950@nixpkgs.nixlore.dev>
References: <476950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476950/commits/96986958c7947c25a1f2c48dd0895bf6711ab2cf
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Port to python2/mk-python-derivation.nix commit bc122a602a1c
("python3Packages.buildPythonPackage:
remove ineffective outputs cleanAttrs").

(cherry picked from commit 66e45249897c1e19833504581f170f43834d4e9c)
---
 .../interpreters/python/python2/mk-python-derivation.nix         | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/interpreters/python/python2/mk-python-derivation.nix b/pkgs/development/interpreters/python/python2/mk-python-derivation.nix
index 0b592af4d90a..2738a3206155 100644
--- a/pkgs/development/interpreters/python/python2/mk-python-derivation.nix
+++ b/pkgs/development/interpreters/python/python2/mk-python-derivation.nix
@@ -187,7 +187,6 @@ let
         "catchConflicts"
         "format"
         "disabledTestPaths"
-        "outputs"
       ])
       // {
 
