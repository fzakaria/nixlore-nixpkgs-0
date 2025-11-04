From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.tezt: 4.2.0 -> 4.3.0
Date: Tue, 04 Nov 2025 03:39:47 +0000
Message-ID: <458332.patch.35eac8d7d1d3@nixpkgs.nixlore.dev>
In-Reply-To: <458332@nixpkgs.nixlore.dev>
References: <458332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458332/commits/35eac8d7d1d34fbcdcc699af6d2d2ec301f95e98
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/tezt/default.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/ocaml-modules/tezt/default.nix b/pkgs/development/ocaml-modules/tezt/default.nix
index db18468d2b81..665373b769c0 100644
--- a/pkgs/development/ocaml-modules/tezt/default.nix
+++ b/pkgs/development/ocaml-modules/tezt/default.nix
@@ -10,15 +10,15 @@
 
 buildDunePackage rec {
   pname = "tezt";
-  version = "4.2.0";
+  version = "4.3.0";
 
-  minimalOCamlVersion = "4.12";
+  minimalOCamlVersion = "4.13";
 
   src = fetchFromGitLab {
     owner = "nomadic-labs";
-    repo = pname;
-    rev = version;
-    hash = "sha256-8+q/A1JccH3CfWxfNhgJU5X+KEp+Uw7nvS72ZcPRsd8=";
+    repo = "tezt";
+    tag = version;
+    hash = "sha256-BF+hNqTm9r2S3jGjmjrw+/SHrr87WSe4YUjkc9WRgNo=";
   };
 
   propagatedBuildInputs = [
