From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mpdscribble: 0.26 -> 0.27
Date: Sat, 28 Nov 2026 01:39:53 +0000
Message-ID: <594420.patch.da5423734d3a@nixpkgs.nixlore.dev>
In-Reply-To: <594420@nixpkgs.nixlore.dev>
References: <594420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594420/commits/da5423734d3a6dc9f8033fadd74bc70823c19af5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mp/mpdscribble/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mp/mpdscribble/package.nix b/pkgs/by-name/mp/mpdscribble/package.nix
index d55ac37ebd6a..f446737f1da8 100644
--- a/pkgs/by-name/mp/mpdscribble/package.nix
+++ b/pkgs/by-name/mp/mpdscribble/package.nix
@@ -16,13 +16,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "mpdscribble";
-  version = "0.26";
+  version = "0.27";
 
   __structuredAttrs = true;
 
   src = fetchurl {
     url = "https://www.musicpd.org/download/mpdscribble/${finalAttrs.version}/mpdscribble-${finalAttrs.version}.tar.xz";
-    sha256 = "sha256-udWCm4nEZXByVsFAAA4aBLHZ06/lDbRqhDz17lS/Ywk=";
+    sha256 = "sha256-+Hr/lyDIozztQ2mVu+BVQ7VMl9K40+CFlNOaBpOTbXo=";
   };
 
   mesonFlags = [
