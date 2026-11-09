From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gftools: 0.10.7 -> 0.10.8
Date: Mon, 09 Nov 2026 17:59:15 +0000
Message-ID: <585609.patch.44f140a0ebeb@nixpkgs.nixlore.dev>
In-Reply-To: <585609@nixpkgs.nixlore.dev>
References: <585609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585609/commits/44f140a0ebeb30d519d7ed262a63d097179917cf
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/gftools/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/gftools/default.nix b/pkgs/development/python-modules/gftools/default.nix
index 021b53b683e1..52aa4d2eb7a9 100644
--- a/pkgs/development/python-modules/gftools/default.nix
+++ b/pkgs/development/python-modules/gftools/default.nix
@@ -60,14 +60,14 @@ let
 in
 buildPythonPackage rec {
   pname = "gftools";
-  version = "0.10.7";
+  version = "0.10.8";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "googlefonts";
     repo = "gftools";
     tag = "v${version}";
-    hash = "sha256-OBPVr5hM4SMlCP1aBAOt/fwV4/bFQwgqTQEu0feUYtI=";
+    hash = "sha256-/tCHmOW9/nZXWzUlLRPJvOM8uHa8bO9ceGS/EM3enPA=";
   };
 
   postPatch = ''
