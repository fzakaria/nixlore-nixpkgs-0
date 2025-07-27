From: "Philipp Bartsch" <phil@grmr.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] usbguard: unpin protobuf_29
Date: Sun, 27 Jul 2025 19:39:59 +0000
Message-ID: <428918.patch.edec20fa2638@nixpkgs.nixlore.dev>
In-Reply-To: <428918@nixpkgs.nixlore.dev>
References: <428918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428918/commits/edec20fa2638533e645161a5b07c632f8c5c63d5
X-GitHub-Login: tnias
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since release 1.1.4 usbguard is protobuf 30 compatible.
---
 pkgs/by-name/us/usbguard/package.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/by-name/us/usbguard/package.nix b/pkgs/by-name/us/usbguard/package.nix
index baa057785a9b..5a6e5976de3a 100644
--- a/pkgs/by-name/us/usbguard/package.nix
+++ b/pkgs/by-name/us/usbguard/package.nix
@@ -16,14 +16,11 @@
   libqb,
   libseccomp,
   polkit,
-  protobuf_29,
+  protobuf,
   audit,
   libsodium,
 }:
 
-let
-  protobuf = protobuf_29;
-in
 stdenv.mkDerivation rec {
   version = "1.1.4";
   pname = "usbguard";
