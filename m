From: "thtrf" <thtrf@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linuxPackages.rtl8852bu: fix build
Date: Sat, 13 Sep 2025 16:56:13 +0000
Message-ID: <442670.patch.ccfbb6cb80e0@nixpkgs.nixlore.dev>
In-Reply-To: <442670@nixpkgs.nixlore.dev>
References: <442670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442670/commits/ccfbb6cb80e0512d82676214af1e1fc0b3aac36f
X-GitHub-Login: thtrf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/rtl8852bu/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/rtl8852bu/default.nix b/pkgs/os-specific/linux/rtl8852bu/default.nix
index 8b317d655509..f71a6233fbff 100644
--- a/pkgs/os-specific/linux/rtl8852bu/default.nix
+++ b/pkgs/os-specific/linux/rtl8852bu/default.nix
@@ -14,8 +14,8 @@ stdenv.mkDerivation (finalAttrs: {
   src = fetchFromGitHub {
     owner = "morrownr";
     repo = "rtl8852bu-20240418";
-    rev = "42de963695ffc7929a4905aed5c5d7da7c1c2715";
-    hash = "sha256-BvOw9MU4eibeMJEOkifKFatCUNGdujNUZav+4D9bYKY=";
+    rev = "1ef537712a55400aad637f53e45b60ed5ee621d7";
+    hash = "sha256-8bO82ytorBYgIT0dNKRocOhiCrUhya7DkkMlJ1XM3Hk=";
   };
 
   nativeBuildInputs = [
