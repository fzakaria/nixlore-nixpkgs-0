From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libpaper: 2.2.8 -> 2.3.0
Date: Mon, 07 Sep 2026 12:45:32 +0000
Message-ID: <560879.patch.e2e16751ad66@nixpkgs.nixlore.dev>
In-Reply-To: <560879@nixpkgs.nixlore.dev>
References: <560879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560879/commits/e2e16751ad66087aff37494dcad87845ccd54b57
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libpaper/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libpaper/package.nix b/pkgs/by-name/li/libpaper/package.nix
index 71c6f5326aeb..238686c2b212 100644
--- a/pkgs/by-name/li/libpaper/package.nix
+++ b/pkgs/by-name/li/libpaper/package.nix
@@ -6,12 +6,12 @@
 }:
 
 stdenv.mkDerivation (finalAttrs: {
-  version = "2.2.8";
+  version = "2.3.0";
   pname = "libpaper";
 
   src = fetchurl {
     url = "https://github.com/rrthomas/libpaper/releases/download/v${finalAttrs.version}/libpaper-${finalAttrs.version}.tar.gz";
-    hash = "sha256-HjMFcWkBkYdOykFex2iJ3RG6uYh6IwLWo2Zc0IHE13s=";
+    hash = "sha256-iCscdjYFL8mjGMqiApKzVha1iIJLcOcFMBgmKymxQJo=";
   };
 
   nativeBuildInputs = [ autoreconfHook ];
