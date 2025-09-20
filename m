From: "Naxdy" <naxdy@naxdy.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] libosmoabis: use `linphonePackages`
Date: Sat, 20 Sep 2025 11:26:09 +0000
Message-ID: <444603.patch.358a40177d8d@nixpkgs.nixlore.dev>
In-Reply-To: <444603@nixpkgs.nixlore.dev>
References: <444603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444603/commits/358a40177d8d6614dfe026f95fd4a3ebd6c073ab
X-GitHub-Login: Naxdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libosmoabis/package.nix | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/li/libosmoabis/package.nix b/pkgs/by-name/li/libosmoabis/package.nix
index 0fb61587d710..ad13ba6ad468 100644
--- a/pkgs/by-name/li/libosmoabis/package.nix
+++ b/pkgs/by-name/li/libosmoabis/package.nix
@@ -6,8 +6,7 @@
   pkg-config,
   libosmocore,
   libosmo-netif,
-  ortp,
-  bctoolbox,
+  linphonePackages,
 }:
 
 stdenv.mkDerivation rec {
@@ -35,8 +34,8 @@ stdenv.mkDerivation rec {
   buildInputs = [
     libosmocore
     libosmo-netif
-    ortp
-    bctoolbox
+    linphonePackages.ortp
+    linphonePackages.bctoolbox
   ];
 
   enableParallelBuilding = true;
