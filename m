From: "doprz" <52579214+doprz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] dipc: 1.0.0 -> 1.1.0
Date: Sat, 20 Dec 2025 05:00:29 +0000
Message-ID: <472612.patch.df9f124b6925@nixpkgs.nixlore.dev>
In-Reply-To: <472612@nixpkgs.nixlore.dev>
References: <472612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472612/commits/df9f124b6925d2fc3800de2eb927cc4980af4779
X-GitHub-Login: doprz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/di/dipc/package.nix | 13 ++++++++-----
 1 file changed, 8 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/di/dipc/package.nix b/pkgs/by-name/di/dipc/package.nix
index 585f46badbca..e5055ae9d055 100644
--- a/pkgs/by-name/di/dipc/package.nix
+++ b/pkgs/by-name/di/dipc/package.nix
@@ -6,16 +6,16 @@
 
 rustPlatform.buildRustPackage {
   pname = "dipc";
-  version = "1.0.0";
+  version = "1.1.0";
 
   src = fetchFromGitHub {
     owner = "doprz";
     repo = "dipc";
-    rev = "bf578bd9474084b7099ef665138667e486dce671";
-    hash = "sha256-RXEC8bwdnUOaDmYIb7ci/JD+vi16tBn55FRsUmwaRzk=";
+    rev = "b111b8cb997e3337974f861f44a73b557fb3c294";
+    hash = "sha256-qP7LRwNIM92p5xQeuvQ03kwBM/HnRH+BniiKeYoihKw=";
   };
 
-  cargoHash = "sha256-1vjVuAawuquPqem1as6xIv/ZJCzjgC4k0uyPSlrvpeg=";
+  cargoHash = "sha256-F6EYnkquvTsw4C7rl28Y1h9i9ChGccwZGkYSVrsEhVk=";
 
   meta = {
     description = "Convert your favorite images and wallpapers with your favorite color palettes/themes";
@@ -24,7 +24,10 @@ rustPlatform.buildRustPackage {
       mit
       asl20
     ];
-    maintainers = with lib.maintainers; [ ByteSudoer ];
+    maintainers = with lib.maintainers; [
+      doprz
+      ByteSudoer
+    ];
     mainProgram = "dipc";
   };
 }
