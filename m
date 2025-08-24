From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cerberus: 0-unstable-2025-07-25 -> 0-unstable-2025-08-18
Date: Sun, 24 Aug 2025 14:36:25 +0000
Message-ID: <436488.patch.2fdf11e6f625@nixpkgs.nixlore.dev>
In-Reply-To: <436488@nixpkgs.nixlore.dev>
References: <436488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436488/commits/2fdf11e6f6250f842890b66b4eab8c64bd206eba
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ce/cerberus/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ce/cerberus/package.nix b/pkgs/by-name/ce/cerberus/package.nix
index 73454ad04917..4d7c257dd995 100644
--- a/pkgs/by-name/ce/cerberus/package.nix
+++ b/pkgs/by-name/ce/cerberus/package.nix
@@ -8,13 +8,13 @@
 }:
 ocamlPackages.buildDunePackage {
   pname = "cerberus";
-  version = "0-unstable-2025-07-25";
+  version = "0-unstable-2025-08-18";
 
   src = fetchFromGitHub {
     owner = "rems-project";
     repo = "cerberus";
-    rev = "9f8f2d375366e8c6c3c60dcf2da757344d877b14";
-    hash = "sha256-wwc2XXQ3AdXBhBX7FPhpm56w3g9rrC8tESelcXSwjPE=";
+    rev = "9eb2ce27adc4a45c69da347c660d9b5477d764a8";
+    hash = "sha256-++fCZvk4ee166eciipTQ8GId6DWrG6aonAzHpK/10f0=";
   };
 
   minimalOCamlVersion = "4.12";
