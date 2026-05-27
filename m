From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libcdr: 0.1.8 -> 0.1.9
Date: Wed, 27 May 2026 03:29:01 +0000
Message-ID: <524675.patch.d46a2aee5a5a@nixpkgs.nixlore.dev>
In-Reply-To: <524675@nixpkgs.nixlore.dev>
References: <524675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524675/commits/d46a2aee5a5accc2505525029e807a0e1d17c286
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libcdr/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libcdr/package.nix b/pkgs/by-name/li/libcdr/package.nix
index ffe4268e7513..5aae3f0ce3cf 100644
--- a/pkgs/by-name/li/libcdr/package.nix
+++ b/pkgs/by-name/li/libcdr/package.nix
@@ -15,11 +15,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libcdr";
-  version = "0.1.8";
+  version = "0.1.9";
 
   src = fetchurl {
     url = "https://dev-www.libreoffice.org/src/libcdr-${finalAttrs.version}.tar.xz";
-    hash = "sha256-ztZ3yDALKckdMAS7Hd3wuZdhv1VEmRwmwu6PQn6HGTw=";
+    hash = "sha256-97tqvdfyJoIPKIqT3Y0HdZgzwCUNniAq+Q+bMSxGZaM=";
   };
 
   strictDeps = true;
