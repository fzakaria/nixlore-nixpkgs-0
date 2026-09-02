From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pinentry-egui: 0-unstable-2026-07-10 -> 0.2.1
Date: Wed, 02 Sep 2026 22:29:44 +0000
Message-ID: <559308.patch.f7fad49e9e88@nixpkgs.nixlore.dev>
In-Reply-To: <559308@nixpkgs.nixlore.dev>
References: <559308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559308/commits/f7fad49e9e88201265283e2677083316319302b7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pi/pinentry-egui/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/pi/pinentry-egui/package.nix b/pkgs/by-name/pi/pinentry-egui/package.nix
index 916ff8448c73..d6ee3b172556 100644
--- a/pkgs/by-name/pi/pinentry-egui/package.nix
+++ b/pkgs/by-name/pi/pinentry-egui/package.nix
@@ -18,7 +18,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "pinentry-egui";
-  version = "0-unstable-2026-07-10";
+  version = "0.2.1";
 
   src = fetchFromGitHub {
     owner = "dsociative";
