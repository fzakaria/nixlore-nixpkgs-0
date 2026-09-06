From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qui: migrate to typescript 7
Date: Sun, 06 Sep 2026 12:53:47 +0000
Message-ID: <560536.patch.7db3ae6e533b@nixpkgs.nixlore.dev>
In-Reply-To: <560536@nixpkgs.nixlore.dev>
References: <560536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560536/commits/7db3ae6e533bf9214afd62d558c77d5e878f0f13
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qu/qui/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/qu/qui/package.nix b/pkgs/by-name/qu/qui/package.nix
index ab22503247e8..678d00be0ee9 100644
--- a/pkgs/by-name/qu/qui/package.nix
+++ b/pkgs/by-name/qu/qui/package.nix
@@ -9,7 +9,7 @@
   pnpm_11,
   fetchPnpmDeps,
   pnpmConfigHook,
-  typescript_5,
+  typescript_7,
   versionCheckHook,
 }:
 buildGo126Module (finalAttrs: {
@@ -30,7 +30,7 @@ buildGo126Module (finalAttrs: {
       nodejs
       pnpmConfigHook
       pnpm_11
-      typescript_5
+      typescript_7
     ];
 
     sourceRoot = "${finalAttrs.src.name}/web";
