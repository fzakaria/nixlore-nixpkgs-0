From: "Marc Bornand" <dev.mbornand@systemb.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] below: add missing zstd dependency
Date: Tue, 10 Nov 2026 09:42:44 +0000
Message-ID: <586021.patch.22be428d0865@nixpkgs.nixlore.dev>
In-Reply-To: <586021@nixpkgs.nixlore.dev>
References: <586021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586021/commits/22be428d0865cedfa5f13f9436faaa698c5ce9ac
X-GitHub-Login: mBornand
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See #570944
---
 pkgs/by-name/be/below/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/be/below/package.nix b/pkgs/by-name/be/below/package.nix
index 616d2d8ff604..7b57b860120e 100644
--- a/pkgs/by-name/be/below/package.nix
+++ b/pkgs/by-name/be/below/package.nix
@@ -7,6 +7,7 @@
   elfutils,
   rustfmt,
   zlib,
+  zstd,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
@@ -44,6 +45,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   buildInputs = [
     elfutils
     zlib
+    zstd
   ];
 
   # needs /sys/fs/cgroup
