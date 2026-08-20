From: "Markus Kowalewski" <markus.kowalewski@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/12] libosmoabis: 2.1.0 -> 2.2.0
Date: Thu, 20 Aug 2026 20:01:27 +0000
Message-ID: <554801.patch.2e83e0bad47e@nixpkgs.nixlore.dev>
In-Reply-To: <554801@nixpkgs.nixlore.dev>
References: <554801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554801/commits/2e83e0bad47e9bcee12008e17020f247da5f207e
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libosmoabis/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libosmoabis/package.nix b/pkgs/by-name/li/libosmoabis/package.nix
index 25ab6fd4d1ce..21d924699ce2 100644
--- a/pkgs/by-name/li/libosmoabis/package.nix
+++ b/pkgs/by-name/li/libosmoabis/package.nix
@@ -11,13 +11,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libosmoabis";
-  version = "2.1.0";
+  version = "2.2.0";
 
   src = fetchFromGitHub {
     owner = "osmocom";
     repo = "libosmo-abis";
     rev = finalAttrs.version;
-    hash = "sha256-jJD7XvwOBisN6womVSrY+V78KpFZ7WBvvh757dAS8y0=";
+    hash = "sha256-VIUEP0fOfahGq0jCJWRiaBYd+rZRSFqjyR0i7a0Rvg0=";
   };
 
   configureFlags = [ "enable_dahdi=false" ];
