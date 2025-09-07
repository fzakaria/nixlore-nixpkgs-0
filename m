From: "Pablo Ovelleiro Corral" <mail@pablo.tools>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/by-name/yg/yggdrasil-keygen/package.nix
Date: Sun, 07 Sep 2025 12:07:47 +0000
Message-ID: <440910.patch.fd335cc224de@nixpkgs.nixlore.dev>
In-Reply-To: <440910@nixpkgs.nixlore.dev>
References: <440910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440910/commits/fd335cc224de3b8532e7c6998ab97e9e3cf2d5a6
X-GitHub-Login: pinpox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: qzylinra <225773816+qzylinra@users.noreply.github.com>
---
 pkgs/by-name/yg/yggdrasil-keygen/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/yg/yggdrasil-keygen/package.nix b/pkgs/by-name/yg/yggdrasil-keygen/package.nix
index 7f59921d1766..19dbad2da536 100644
--- a/pkgs/by-name/yg/yggdrasil-keygen/package.nix
+++ b/pkgs/by-name/yg/yggdrasil-keygen/package.nix
@@ -18,7 +18,7 @@ rustPlatform.buildRustPackage rec {
   cargoHash = "sha256-PKhKdSX/7Frrh5+6Wpr03fzBN2A2lDCvL63igoTlXYI=";
 
   meta = {
-    description = "A small executable to generate yggdrasil keys";
+    description = "Generate yggdrasil keys";
     homepage = "https://github.com/jcgruenhage/yggdrasil-keygen";
     changelog = "https://github.com/jcgruenhage/yggdrasil-keygen/blob/${src.rev}/CHANGELOG.md";
     license = lib.licenses.agpl3Only;
