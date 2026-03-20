From: "Amaan Qureshi" <git@amaanq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] objfw: remove unnecessary `autogen` dependency
Date: Fri, 20 Mar 2026 05:22:36 +0000
Message-ID: <501519.patch.04b492db0f24@nixpkgs.nixlore.dev>
In-Reply-To: <501519@nixpkgs.nixlore.dev>
References: <501519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501519/commits/04b492db0f2455cca40240ee6f88b901e4889145
X-GitHub-Login: amaanq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ob/objfw/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/ob/objfw/package.nix b/pkgs/by-name/ob/objfw/package.nix
index 0ddcc1fc0795..d201aeecf1c7 100644
--- a/pkgs/by-name/ob/objfw/package.nix
+++ b/pkgs/by-name/ob/objfw/package.nix
@@ -1,6 +1,5 @@
 {
   autoconf,
-  autogen,
   automake,
   clangStdenv,
   fetchfossil,
@@ -21,7 +20,6 @@ clangStdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [
     automake
-    autogen
     autoconf
   ];
 
