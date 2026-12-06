From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] extest: 1.0.3 -> 1.0.5
Date: Sun, 06 Dec 2026 03:21:01 +0000
Message-ID: <598185.patch.7385bd38d361@nixpkgs.nixlore.dev>
In-Reply-To: <598185@nixpkgs.nixlore.dev>
References: <598185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598185/commits/7385bd38d361acdbc23c60ac9f1c26c54bd9303a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ex/extest/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ex/extest/package.nix b/pkgs/by-name/ex/extest/package.nix
index 42a589cf366f..f797aa5bc42a 100644
--- a/pkgs/by-name/ex/extest/package.nix
+++ b/pkgs/by-name/ex/extest/package.nix
@@ -6,16 +6,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "extest";
-  version = "1.0.3";
+  version = "1.0.5";
 
   src = fetchFromGitHub {
     owner = "Supreeeme";
     repo = "extest";
     rev = finalAttrs.version;
-    hash = "sha256-4SVZD0aHKsn97B5bhCf7URR6iQhJlYGALKWhDg+lGhU=";
+    hash = "sha256-mFy2fTeQtzzFefeXG88kufwWmGbjoEJ9ZQ/SLoJyjTU=";
   };
 
-  cargoHash = "sha256-OBWgNQ3OfqztaQwbK4fjOp7Lbu58U6j8tbStJ17bIko=";
+  cargoHash = "sha256-u+aOOMej9ZtkKgVAHWfQyQTAiK116DjAeumdzG2Hqzo=";
 
   meta = {
     description = "X11 XTEST reimplementation primarily for Steam Controller on Wayland";
