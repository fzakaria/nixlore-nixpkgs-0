From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] hwloc: remove unused configure flag
Date: Tue, 24 Nov 2026 13:14:45 +0000
Message-ID: <592563.patch.59f4df0169ef@nixpkgs.nixlore.dev>
In-Reply-To: <592563@nixpkgs.nixlore.dev>
References: <592563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592563/commits/59f4df0169ef9b2c600d0f0596f1d1fa7e18c3df
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

"configure: WARNING: unrecognized options: --enable-netloc"
---
 pkgs/by-name/hw/hwloc/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/hw/hwloc/package.nix b/pkgs/by-name/hw/hwloc/package.nix
index 60bbc28b439b..5e9bd276399a 100644
--- a/pkgs/by-name/hw/hwloc/package.nix
+++ b/pkgs/by-name/hw/hwloc/package.nix
@@ -31,7 +31,6 @@ stdenv.mkDerivation (finalAttrs: {
 
   configureFlags = [
     "--localstatedir=/var"
-    "--enable-netloc"
   ];
 
   # XXX: libx11 is not directly needed, but needed as a propagated dep of Cairo.
