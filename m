From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 041/100] liblogging: 1.0.6 -> 1.0.8
Date: Mon, 02 Feb 2026 11:34:51 +0000
Message-ID: <486244.patch.530d93116b6c@nixpkgs.nixlore.dev>
In-Reply-To: <486244@nixpkgs.nixlore.dev>
References: <486244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486244/commits/530d93116b6cb2cf9d0ca3cbdb7a8f5025cecc50
X-GitHub-Login: shaogme
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/liblogging/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/liblogging/package.nix b/pkgs/by-name/li/liblogging/package.nix
index 1f87948f0818..f181a01b955a 100644
--- a/pkgs/by-name/li/liblogging/package.nix
+++ b/pkgs/by-name/li/liblogging/package.nix
@@ -9,11 +9,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "liblogging";
-  version = "1.0.6";
+  version = "1.0.8";
 
   src = fetchurl {
     url = "http://download.rsyslog.com/liblogging/liblogging-${finalAttrs.version}.tar.gz";
-    sha256 = "14xz00mq07qmcgprlj5b2r21ljgpa4sbwmpr6jm2wrf8wms6331k";
+    hash = "sha256-ZEm3u3XcKC7GvxuYp1PJUHRupbGQ7JruCXiB5NxcS/E=";
   };
 
   nativeBuildInputs = [ pkg-config ];
