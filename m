From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libmnl: add dev output
Date: Wed, 21 Jan 2026 11:55:54 +0000
Message-ID: <482263.patch.65f7dc82ec27@nixpkgs.nixlore.dev>
In-Reply-To: <482263@nixpkgs.nixlore.dev>
References: <482263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482263/commits/65f7dc82ec27611616b624d29ebe9010abf8eef2
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libmnl/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/li/libmnl/package.nix b/pkgs/by-name/li/libmnl/package.nix
index ed9e2570b138..f6f521e260df 100644
--- a/pkgs/by-name/li/libmnl/package.nix
+++ b/pkgs/by-name/li/libmnl/package.nix
@@ -13,6 +13,11 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-J0ubkZ7zFSv7PaOhPJUN1g1uK81UIw/+yimNA7QNBSU=";
   };
 
+  outputs = [
+    "out"
+    "dev"
+  ];
+
   meta = {
     description = "Minimalistic user-space library oriented to Netlink developers";
     longDescription = ''
