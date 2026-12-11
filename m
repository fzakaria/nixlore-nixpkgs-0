From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libcdr: 0.1.9 -> 0.1.11
Date: Fri, 11 Dec 2026 03:38:25 +0000
Message-ID: <600607.patch.a6afba875324@nixpkgs.nixlore.dev>
In-Reply-To: <600607@nixpkgs.nixlore.dev>
References: <600607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600607/commits/a6afba875324fa80c7881ee74da9d705a12e099a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libcdr/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libcdr/package.nix b/pkgs/by-name/li/libcdr/package.nix
index 5aae3f0ce3cf..3a1eb811ca71 100644
--- a/pkgs/by-name/li/libcdr/package.nix
+++ b/pkgs/by-name/li/libcdr/package.nix
@@ -15,11 +15,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libcdr";
-  version = "0.1.9";
+  version = "0.1.11";
 
   src = fetchurl {
     url = "https://dev-www.libreoffice.org/src/libcdr-${finalAttrs.version}.tar.xz";
-    hash = "sha256-97tqvdfyJoIPKIqT3Y0HdZgzwCUNniAq+Q+bMSxGZaM=";
+    hash = "sha256-Y5Q8l3feq3xny4LRF+fWj3EiOUab7fBT4brqlv1ISy0=";
   };
 
   strictDeps = true;
