From: "airone01" <airone01@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mullvad-vpn: build with default nodejs
Date: Thu, 05 Nov 2026 13:53:53 +0000
Message-ID: <583619.patch.5c18336b3e0e@nixpkgs.nixlore.dev>
In-Reply-To: <583619@nixpkgs.nixlore.dev>
References: <583619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583619/commits/5c18336b3e0ec5c79a8f9f10bf575b44b70acd0a
X-GitHub-Login: airone01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mu/mullvad-vpn/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/mu/mullvad-vpn/package.nix b/pkgs/by-name/mu/mullvad-vpn/package.nix
index 8b8c919425b9..54f0ad1873f0 100644
--- a/pkgs/by-name/mu/mullvad-vpn/package.nix
+++ b/pkgs/by-name/mu/mullvad-vpn/package.nix
@@ -2,7 +2,6 @@
   lib,
   buildNpmPackage,
   mullvad,
-  nodejs_22,
   replaceVars,
   electron,
   copyDesktopItems,
@@ -17,7 +16,6 @@ buildNpmPackage (finalAttrs: {
   pname = "mullvad-vpn";
   inherit (mullvad) src version;
 
-  nodejs = nodejs_22;
   npmDepsHash = "sha256-CKhPOV0Nd/YoTXqbTQOFrKp3QUacrTJ/B+oEkuFMWsM=";
 
   __structuredAttrs = true;
