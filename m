From: "onatustun" <git@onatustun.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hyprmon: 0.0.14 -> 0.0.15
Date: Sat, 18 Apr 2026 10:27:08 +0000
Message-ID: <511126.patch.f2530d3e397e@nixpkgs.nixlore.dev>
In-Reply-To: <511126@nixpkgs.nixlore.dev>
References: <511126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511126/commits/f2530d3e397e5aa1bc8a92f10048581adad07ed5
X-GitHub-Login: onatustun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hy/hyprmon/package.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/hy/hyprmon/package.nix b/pkgs/by-name/hy/hyprmon/package.nix
index 4c388e5a239d..2c327def665d 100644
--- a/pkgs/by-name/hy/hyprmon/package.nix
+++ b/pkgs/by-name/hy/hyprmon/package.nix
@@ -3,16 +3,15 @@
   buildGo126Module,
   fetchFromGitHub,
 }:
-
 buildGo126Module (finalAttrs: {
   pname = "hyprmon";
-  version = "0.0.14";
+  version = "0.0.15";
 
   src = fetchFromGitHub {
     owner = "erans";
     repo = "hyprmon";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-ObOvC2cIoLTBaGmpTAkm2y4vzqg61z+JZotEnmef1eE=";
+    hash = "sha256-dcjEnxSQwXUPJ44gj7pVPQtZUkBXbqLvQgmhYvANz8o=";
   };
 
   vendorHash = "sha256-n4RZxpsrlSUD3B/GLVoM2CPckvDkbyaMyg6h4QNbuH0=";
