From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xterm: 411 -> 412
Date: Mon, 12 Oct 2026 20:11:46 +0000
Message-ID: <573344.patch.5647dad8b827@nixpkgs.nixlore.dev>
In-Reply-To: <573344@nixpkgs.nixlore.dev>
References: <573344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573344/commits/5647dad8b8276ecbb24b92002dd8bfc6b0eac07d
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes: https://invisible-island.net/xterm/xterm.log.html#xterm_412
---
 pkgs/by-name/xt/xterm/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/xt/xterm/package.nix b/pkgs/by-name/xt/xterm/package.nix
index 20ff4cec75d2..8679e752ee6a 100644
--- a/pkgs/by-name/xt/xterm/package.nix
+++ b/pkgs/by-name/xt/xterm/package.nix
@@ -24,14 +24,14 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "xterm";
-  version = "411";
+  version = "412";
 
   src = fetchurl {
     urls = [
       "https://invisible-island.net/archives/xterm/xterm-${finalAttrs.version}.tgz"
       "https://invisible-mirror.net/archives/xterm/xterm-${finalAttrs.version}.tgz"
     ];
-    hash = "sha256-lpvig2cN6t1mk0hlxN5sWrBF46P6zCsijez5GiDYw2w=";
+    hash = "sha256-tIvHgMHLwU9tiSafflk3Eq9glYdpYNZQvii1Xl2tZaY=";
   };
 
   patches = [ ./sixel-256.support.patch ];
