From: =?utf-8?q?Ga=C3=ABl_James?= <gaeljames@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] airgorah: fix typo `dessktopItems`
Date: Thu, 18 Dec 2025 20:48:32 +0000
Message-ID: <472167.patch.d1ed945f9de2@nixpkgs.nixlore.dev>
In-Reply-To: <472167@nixpkgs.nixlore.dev>
References: <472167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472167/commits/d1ed945f9de2eb5d6e1f24cf927aea1eec3a6902
X-GitHub-Login: gaelj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ai/airgorah/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ai/airgorah/package.nix b/pkgs/by-name/ai/airgorah/package.nix
index bd9710c940b5..82b9c16d7646 100644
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
