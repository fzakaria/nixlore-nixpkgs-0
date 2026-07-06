From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] librevenge: 0.0.5 -> 0.0.6
Date: Mon, 06 Jul 2026 15:38:14 +0000
Message-ID: <538990.patch.b00025d8fa9d@nixpkgs.nixlore.dev>
In-Reply-To: <538990@nixpkgs.nixlore.dev>
References: <538990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538990/commits/b00025d8fa9d67fe23372e0662f1f32680f5160d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/librevenge/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/librevenge/package.nix b/pkgs/by-name/li/librevenge/package.nix
index 3f023b20b60f..f95a20070669 100644
--- a/pkgs/by-name/li/librevenge/package.nix
+++ b/pkgs/by-name/li/librevenge/package.nix
@@ -10,11 +10,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "librevenge";
-  version = "0.0.5";
+  version = "0.0.6";
 
   src = fetchurl {
     url = "mirror://sourceforge/project/libwpd/librevenge/librevenge-${finalAttrs.version}/librevenge-${finalAttrs.version}.tar.xz";
-    sha256 = "sha256-EG0MRLtkCLE0i54EZWZvqDuBYXdmWiLNAX6IbBqu6zQ=";
+    sha256 = "sha256-GerPXOVdf+apkKRRQlic332gx7aHAXl/EzSCy0Txifo=";
   };
 
   nativeBuildInputs = [ pkg-config ];
