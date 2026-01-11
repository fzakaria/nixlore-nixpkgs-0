From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ipxe: 1.21.1-unstable-2025-12-29 -> 1.21.1-unstable-2026-01-10
Date: Sun, 11 Jan 2026 08:15:16 +0000
Message-ID: <478957.patch.2a5da6f05506@nixpkgs.nixlore.dev>
In-Reply-To: <478957@nixpkgs.nixlore.dev>
References: <478957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478957/commits/2a5da6f0550603f6ed41492143f1b117ffbef5aa
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ip/ipxe/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ip/ipxe/package.nix b/pkgs/by-name/ip/ipxe/package.nix
index b874257659d8..f790a8f6e926 100644
--- a/pkgs/by-name/ip/ipxe/package.nix
+++ b/pkgs/by-name/ip/ipxe/package.nix
@@ -48,7 +48,7 @@ in
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "ipxe";
-  version = "1.21.1-unstable-2025-12-29";
+  version = "1.21.1-unstable-2026-01-10";
 
   nativeBuildInputs = [
     mtools
@@ -66,8 +66,8 @@ stdenv.mkDerivation (finalAttrs: {
   src = fetchFromGitHub {
     owner = "ipxe";
     repo = "ipxe";
-    rev = "7c39c04a537ce29dccc6f2bae9749d1d371429c1";
-    hash = "sha256-tqOTv9f9teCQUgt52/cdAM9kE5678Bk9956cWDTDZAg=";
+    rev = "9c01c5a5dacb54167132d9a27259b23acdf091d6";
+    hash = "sha256-7Gsczc6jcUT0jDHNrgYWycqTs2/x3eqzbFwEwz8Z8kU=";
   };
 
   # Calling syslinux on a FAT image isn't going to work on Aarch64.
