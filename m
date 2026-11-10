From: "ceridwen15" <ceridwen@tutamail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mprisence: use system aws-lc
Date: Tue, 10 Nov 2026 01:53:20 +0000
Message-ID: <585849.patch.c3dbf6eff9d3@nixpkgs.nixlore.dev>
In-Reply-To: <585849@nixpkgs.nixlore.dev>
References: <585849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585849/commits/c3dbf6eff9d3da27a32d633a4f53ed0fda75211a
X-GitHub-Login: NonsensicalNickname
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mp/mprisence/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/mp/mprisence/package.nix b/pkgs/by-name/mp/mprisence/package.nix
index fea1dd9fc9dc..3a68bf13c680 100644
--- a/pkgs/by-name/mp/mprisence/package.nix
+++ b/pkgs/by-name/mp/mprisence/package.nix
@@ -5,6 +5,7 @@
   pkg-config,
   dbus,
   openssl,
+  aws-lc,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
@@ -25,6 +26,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   buildInputs = [
     dbus
     openssl
+    aws-lc
   ];
 
   meta = {
