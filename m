From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.datastar-py: 1.0.2 -> 1.0.3
Date: Sun, 27 Sep 2026 16:14:15 +0000
Message-ID: <567543.patch.cc80b9c58676@nixpkgs.nixlore.dev>
In-Reply-To: <567543@nixpkgs.nixlore.dev>
References: <567543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567543/commits/cc80b9c5867678248db6de774dacdbd1e31309fe
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/datastar-py/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/datastar-py/default.nix b/pkgs/development/python-modules/datastar-py/default.nix
index 689dcc53e1bd..6ce4a9d85de0 100644
--- a/pkgs/development/python-modules/datastar-py/default.nix
+++ b/pkgs/development/python-modules/datastar-py/default.nix
@@ -15,14 +15,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "datastar-py";
-  version = "1.0.2";
+  version = "1.0.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "starfederation";
     repo = "datastar-python";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-epshwHwpRnrgOQ6/jiy6Iyv4y1fa5ZipgiFShKEOxtA=";
+    hash = "sha256-af6B1/1eBC0L20YJ6PkKBCg8dM+60+gRmvL+FH52u1U=";
   };
 
   build-system = [ hatchling ];
