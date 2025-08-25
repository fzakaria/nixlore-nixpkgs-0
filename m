From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] octavePackages.image: 2.16.1 -> 2.18.1
Date: Mon, 25 Aug 2025 04:17:56 +0000
Message-ID: <436671.patch.46aa320299c3@nixpkgs.nixlore.dev>
In-Reply-To: <436671@nixpkgs.nixlore.dev>
References: <436671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436671/commits/46aa320299c3066886159ec4ecfff8ecf0eea7e6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/octave-modules/image/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/octave-modules/image/default.nix b/pkgs/development/octave-modules/image/default.nix
index 7258dc401f2b..5ea0c3f8353c 100644
--- a/pkgs/development/octave-modules/image/default.nix
+++ b/pkgs/development/octave-modules/image/default.nix
@@ -6,11 +6,11 @@
 
 buildOctavePackage rec {
   pname = "image";
-  version = "2.16.1";
+  version = "2.18.1";
 
   src = fetchurl {
     url = "mirror://sourceforge/octave/${pname}-${version}.tar.gz";
-    sha256 = "sha256-NKhPdVJh9sjYgtCLB1Z0ZOol3BUVBy72iG8rJuv28Kc=";
+    sha256 = "sha256-1O7QV5eCwu+qCBjeLyDxOydus9S0s9YzR8cxfYTilTE=";
   };
 
   meta = {
