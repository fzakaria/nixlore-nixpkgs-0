From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] tango-icon-theme: change to SRI hash
Date: Sun, 31 May 2026 11:00:05 +0000
Message-ID: <526292.patch.c96131c9f3a3@nixpkgs.nixlore.dev>
In-Reply-To: <526292@nixpkgs.nixlore.dev>
References: <526292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526292/commits/c96131c9f3a35365415bffe30a3da4b09518a9f6
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ta/tango-icon-theme/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ta/tango-icon-theme/package.nix b/pkgs/by-name/ta/tango-icon-theme/package.nix
index e2d7277ee0d7..907e09194c36 100644
--- a/pkgs/by-name/ta/tango-icon-theme/package.nix
+++ b/pkgs/by-name/ta/tango-icon-theme/package.nix
@@ -18,7 +18,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   src = fetchurl {
     url = "https://tango.freedesktop.org/releases/tango-icon-theme-${finalAttrs.version}.tar.gz";
-    sha256 = "13n8cpml71w6zfm2jz5fa7r1z18qlzk4gv07r6n1in2p5l1xi63f";
+    hash = "sha256-bpjYAy1X2BisyQfsR+anGIUf8lGufCmq+4aHQ+tlyI4=";
   };
 
   patches = [ ./rsvg-convert.patch ];
