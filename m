From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ytree: 2.13 -> 2.14
Date: Tue, 10 Nov 2026 12:51:43 +0000
Message-ID: <586078.patch.dfd59c65e8b0@nixpkgs.nixlore.dev>
In-Reply-To: <586078@nixpkgs.nixlore.dev>
References: <586078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586078/commits/dfd59c65e8b0993d28d9cdc9ebe3255acf5faa78
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/yt/ytree/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/yt/ytree/package.nix b/pkgs/by-name/yt/ytree/package.nix
index 15a0fc1164a1..848e5d366214 100644
--- a/pkgs/by-name/yt/ytree/package.nix
+++ b/pkgs/by-name/yt/ytree/package.nix
@@ -8,11 +8,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "ytree";
-  version = "2.13";
+  version = "2.14";
 
   src = fetchurl {
     url = "https://han.de/~werner/ytree-${finalAttrs.version}.tar.gz";
-    hash = "sha256-yu7qwzTayDkhvYtletLUzyNMFdpP/H0V2tC9qZ5S8Zc=";
+    hash = "sha256-HayM55oHXBfeFZODwgVpYfUb8RYK3jZh56gxdVvsD5M=";
   };
 
   patches = [
