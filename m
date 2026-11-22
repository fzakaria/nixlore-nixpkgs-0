From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] libxfont_2: 2.0.9 -> 2.0.10
Date: Sun, 22 Nov 2026 07:31:57 +0000
Message-ID: <591622.patch.6f91454145fa@nixpkgs.nixlore.dev>
In-Reply-To: <591622@nixpkgs.nixlore.dev>
References: <591622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591622/commits/6f91454145fac4c56a89945c628980ee563014e5
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

announcement: https://lists.x.org/archives/xorg-announce/2026-November/003767.html
advisory: https://lists.x.org/archives/xorg-announce/2026-November/003765.html
(cherry picked from commit 571f9dd81d692e73d7f5010385cf03d7464cba09)
---
 pkgs/by-name/li/libxfont_2/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libxfont_2/package.nix b/pkgs/by-name/li/libxfont_2/package.nix
index c36f445bfe43..867ed1e148f0 100644
--- a/pkgs/by-name/li/libxfont_2/package.nix
+++ b/pkgs/by-name/li/libxfont_2/package.nix
@@ -15,7 +15,7 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "libxfont_2";
-  version = "2.0.9";
+  version = "2.0.10";
 
   outputs = [
     "out"
@@ -24,7 +24,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   src = fetchurl {
     url = "mirror://xorg/individual/lib/libXfont2-${finalAttrs.version}.tar.xz";
-    hash = "sha256-8EKjcGZoFee5Qem3AZAkdVvRxsKVSvv6UVrzeCUXmeI=";
+    hash = "sha256-zvH0rZzWn0ObsaxIS9yPnX+OcCFbktjKhrluMVE+X5w=";
   };
 
   strictDeps = true;
