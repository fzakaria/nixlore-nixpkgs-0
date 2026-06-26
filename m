From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libcpucycles: 20260105 -> 20260901
Date: Fri, 26 Jun 2026 03:55:59 +0000
Message-ID: <535467.patch.d4bec3eaa717@nixpkgs.nixlore.dev>
In-Reply-To: <535467@nixpkgs.nixlore.dev>
References: <535467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535467/commits/d4bec3eaa717882608f7b6da840b0f203fc401f2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libcpucycles/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libcpucycles/package.nix b/pkgs/by-name/li/libcpucycles/package.nix
index c1c5f1a24a8d..bb34cc4d6735 100644
--- a/pkgs/by-name/li/libcpucycles/package.nix
+++ b/pkgs/by-name/li/libcpucycles/package.nix
@@ -8,11 +8,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libcpucycles";
-  version = "20260105";
+  version = "20260901";
 
   src = fetchzip {
     url = "https://cpucycles.cr.yp.to/libcpucycles-${finalAttrs.version}.tar.gz";
-    hash = "sha256-hWmMLBadM/E/kF8D/cTjU+G0f2HTkZQlKoIWsgzAFj0=";
+    hash = "sha256-YMfzAWUWvNvzRfVesbSfFEOy82pg05utdeZ4BYPPQlM=";
   };
 
   patches = [ ./environment-variable-tools.patch ];
