From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] python2Packages.buildPythonPackage: remove ineffective outputs cleanAttrs
Date: Wed, 29 Apr 2026 21:13:39 +0000
Message-ID: <514861.patch.7ef5b0e6634f@nixpkgs.nixlore.dev>
In-Reply-To: <514861@nixpkgs.nixlore.dev>
References: <514861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514861/commits/7ef5b0e6634f370e7b02fe428cbcfe9c09a7b8ef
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
 
