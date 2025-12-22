From: =?utf-8?q?Ga=C3=ABl_James?= <gaeljames@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] airgorah: fix typo `dessktopItems`
Date: Mon, 22 Dec 2025 22:43:10 +0000
Message-ID: <473432.patch.255d9f645ad1@nixpkgs.nixlore.dev>
In-Reply-To: <473432@nixpkgs.nixlore.dev>
References: <473432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473432/commits/255d9f645ad1f4fd7f41af1899b2aa4aee1937eb
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit d1ed945f9de2eb5d6e1f24cf927aea1eec3a6902)
---
 pkgs/by-name/ai/airgorah/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ai/airgorah/package.nix b/pkgs/by-name/ai/airgorah/package.nix
index bbab7c978ff3..f9ff9b6966cc 100644
--- a/pkgs/by-name/ai/airgorah/package.nix
+++ b/pkgs/by-name/ai/airgorah/package.nix
@@ -44,7 +44,7 @@ rustPlatform.buildRustPackage rec {
     install -Dm644 icons/app_icon.png $out/share/icons/hicolor/1024x1024/apps/airgorah.png
   '';
 
-  dessktopItems = [
+  desktopItems = [
     (makeDesktopItem {
       name = "airgorah";
       comment = "A WiFi auditing software that can perform deauth attacks and passwords cracking";
