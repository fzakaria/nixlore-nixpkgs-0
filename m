From: "poz" <poz@poz.pet>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pixelflasher: 9.2.1.0 -> 10.0.0.0
Date: Fri, 25 Sep 2026 22:03:46 +0000
Message-ID: <566980.patch.ee2d4e00b886@nixpkgs.nixlore.dev>
In-Reply-To: <566980@nixpkgs.nixlore.dev>
References: <566980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566980/commits/ee2d4e00b886af63d9e261ac110dc0ec83f1f031
X-GitHub-Login: imnotpoz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pi/pixelflasher/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pi/pixelflasher/package.nix b/pkgs/by-name/pi/pixelflasher/package.nix
index 4b6580d6320b..8e5695933802 100644
--- a/pkgs/by-name/pi/pixelflasher/package.nix
+++ b/pkgs/by-name/pi/pixelflasher/package.nix
@@ -10,14 +10,14 @@
 }:
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "pixelflasher";
-  version = "9.2.1.0";
+  version = "10.0.0.0";
   pyproject = false;
 
   src = fetchFromGitHub {
     owner = "badabing2005";
     repo = "PixelFlasher";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-2MUtmG4waVT1EDXuio4lU/FSEkfOBDRPnTfPzOk1Fd4=";
+    hash = "sha256-wHdNpRElGlRzVlhSncSm9gTKWle+l5oxKE09R0iOO4A=";
   };
 
   desktopItems = [
