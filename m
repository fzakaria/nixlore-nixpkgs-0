From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] prometheus-smokeping-prober: 0.10.0 -> 0.11.0
Date: Mon, 09 Mar 2026 19:47:27 +0000
Message-ID: <498329.patch.5dc4b9204a7c@nixpkgs.nixlore.dev>
In-Reply-To: <498329@nixpkgs.nixlore.dev>
References: <498329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498329/commits/5dc4b9204a7c610d0755256c7570ed6822c6f155
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/prometheus-smokeping-prober/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pr/prometheus-smokeping-prober/package.nix b/pkgs/by-name/pr/prometheus-smokeping-prober/package.nix
index eeed06ca0d26..a28e0517ae62 100644
--- a/pkgs/by-name/pr/prometheus-smokeping-prober/package.nix
+++ b/pkgs/by-name/pr/prometheus-smokeping-prober/package.nix
@@ -7,7 +7,7 @@
 
 buildGoModule rec {
   pname = "smokeping_prober";
-  version = "0.10.0";
+  version = "0.11.0";
 
   ldflags =
     let
@@ -31,9 +31,9 @@ buildGoModule rec {
     owner = "SuperQ";
     repo = "smokeping_prober";
     rev = "v${version}";
-    sha256 = "sha256-dsdwXBTAPkMjaAWBjkNiJEaKi5cIcr1qctVDTuzmjAo=";
+    sha256 = "sha256-h0HpxfYYfDY+dkKOBTBs3fFGY7td1YsL8b/NY6aJY/w=";
   };
-  vendorHash = "sha256-anc4YtkfkPt8mXRZcVD8kQt2X2O3SCpRWPIqV4yz92E=";
+  vendorHash = "sha256-On5Xpn9V1XeyyGfy7xA1MwV4gO6GMcdine1f4tDZPJ4=";
 
   doCheck = true;
 
