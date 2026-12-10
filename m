From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bcu: 1.1.128 -> 1.1.132
Date: Thu, 10 Dec 2026 09:39:12 +0000
Message-ID: <600257.patch.1bd312936c48@nixpkgs.nixlore.dev>
In-Reply-To: <600257@nixpkgs.nixlore.dev>
References: <600257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600257/commits/1bd312936c48598527b288fe55b404705be168d4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261210093912.AuSByovdqKA9zjOq7SV9W3Bt6SzhWRR-8Xaq23gPXr4@z>

---
 pkgs/by-name/bc/bcu/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/bc/bcu/package.nix b/pkgs/by-name/bc/bcu/package.nix
index bab3a3d63232..a7eee2c149a5 100644
--- a/pkgs/by-name/bc/bcu/package.nix
+++ b/pkgs/by-name/bc/bcu/package.nix
@@ -13,13 +13,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "bcu";
-  version = "1.1.128";
+  version = "1.1.132";
 
   src = fetchFromGitHub {
     owner = "nxp-imx";
     repo = "bcu";
     tag = "bcu_${finalAttrs.version}";
-    hash = "sha256-8q9xJYEZfyC8ETNi3q8YQOtBGMmI4EQLp7LKxPaU65Q=";
+    hash = "sha256-p2bbh75VgFi2X2eCBlMbrcK9e9zMVloFCdHihXxyeI8=";
   };
 
   patches = [ ./darwin-install.patch ];
