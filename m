From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sil-padauk: 5.100 -> 6.000
Date: Tue, 17 Mar 2026 12:34:38 +0000
Message-ID: <500714.patch.fd7249c43713@nixpkgs.nixlore.dev>
In-Reply-To: <500714@nixpkgs.nixlore.dev>
References: <500714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500714/commits/fd7249c4371386309b6ad5c76064ade83ed5d598
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/si/sil-padauk/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/si/sil-padauk/package.nix b/pkgs/by-name/si/sil-padauk/package.nix
index d77733d52b91..871bfcb469b0 100644
--- a/pkgs/by-name/si/sil-padauk/package.nix
+++ b/pkgs/by-name/si/sil-padauk/package.nix
@@ -6,11 +6,11 @@
 
 stdenvNoCC.mkDerivation rec {
   pname = "sil-padauk";
-  version = "5.100";
+  version = "6.000";
 
   src = fetchzip {
     url = "https://software.sil.org/downloads/r/padauk/Padauk-${version}.zip";
-    hash = "sha256-Y4ZcxbPcgF349wDuT352xqaJji+FMfBH6P7WSWOw2iI=";
+    hash = "sha256-zxhYMQ+Go00vETokHpPHIqrVLxuM0F8OKIXATtE3S2s=";
   };
 
   installPhase = ''
