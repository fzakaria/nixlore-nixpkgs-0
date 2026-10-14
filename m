From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] libcdio-paranoia: use full version and not just the suffix
Date: Wed, 14 Oct 2026 21:09:03 +0000
Message-ID: <574146.patch.93f45d6204ee@nixpkgs.nixlore.dev>
In-Reply-To: <574146@nixpkgs.nixlore.dev>
References: <574146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574146/commits/93f45d6204ee77105df6c58181f66471c7cd9910
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libcdio-paranoia/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libcdio-paranoia/package.nix b/pkgs/by-name/li/libcdio-paranoia/package.nix
index a656a7e1d321..181d2128b210 100644
--- a/pkgs/by-name/li/libcdio-paranoia/package.nix
+++ b/pkgs/by-name/li/libcdio-paranoia/package.nix
@@ -10,12 +10,12 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libcdio-paranoia";
-  version = "2.0.2";
+  version = "10.2+2.0.2";
 
   src = fetchFromGitHub {
     owner = "libcdio";
     repo = "libcdio-paranoia";
-    rev = "release-10.2+${finalAttrs.version}";
+    rev = "release-${finalAttrs.version}";
     hash = "sha256-n05PSVgh6z7BFPq4CjJa5DqCO7Huj8Bsg0x3HQPsbeI=";
   };
 
