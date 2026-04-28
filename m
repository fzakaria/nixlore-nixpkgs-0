From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mergerfs: 2.41.1 -> 2.42.0
Date: Tue, 28 Apr 2026 12:46:49 +0000
Message-ID: <514409.patch.8cbcedbaef75@nixpkgs.nixlore.dev>
In-Reply-To: <514409@nixpkgs.nixlore.dev>
References: <514409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514409/commits/8cbcedbaef753b2d660d84d50dd300e7d6512ddd
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/me/mergerfs/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/me/mergerfs/package.nix b/pkgs/by-name/me/mergerfs/package.nix
index 401b07b2a49c..e14937ffab62 100644
--- a/pkgs/by-name/me/mergerfs/package.nix
+++ b/pkgs/by-name/me/mergerfs/package.nix
@@ -15,13 +15,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "mergerfs";
-  version = "2.41.1";
+  version = "2.42.0";
 
   src = fetchFromGitHub {
     owner = "trapexit";
     repo = "mergerfs";
     rev = finalAttrs.version;
-    sha256 = "sha256-pXge+/5Ti4+e0aSbWLg6roIcg+3foAvSHP/Obd0EiE4=";
+    sha256 = "sha256-yDICW/iEExvUuuPV6EAd7KRcsHntkrsv9042NnZP/MU=";
   };
 
   env.NIX_CFLAGS_COMPILE = toString [
