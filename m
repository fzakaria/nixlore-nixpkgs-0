From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ipxe: 1.21.1-unstable-2025-12-03 -> 1.21.1-unstable-2025-12-08
Date: Thu, 11 Dec 2025 01:18:23 +0000
Message-ID: <469769.patch.877d60d4f10a@nixpkgs.nixlore.dev>
In-Reply-To: <469769@nixpkgs.nixlore.dev>
References: <469769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469769/commits/877d60d4f10a6a5692e8fd6c6c79d77057bb0d7a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ip/ipxe/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ip/ipxe/package.nix b/pkgs/by-name/ip/ipxe/package.nix
index f2eb381cec8d..c72a70ee6065 100644
--- a/pkgs/by-name/ip/ipxe/package.nix
+++ b/pkgs/by-name/ip/ipxe/package.nix
@@ -48,7 +48,7 @@ in
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "ipxe";
-  version = "1.21.1-unstable-2025-12-03";
+  version = "1.21.1-unstable-2025-12-08";
 
   nativeBuildInputs = [
     mtools
@@ -66,8 +66,8 @@ stdenv.mkDerivation (finalAttrs: {
   src = fetchFromGitHub {
     owner = "ipxe";
     repo = "ipxe";
-    rev = "64f936d5dfbce7e1d6dd719848caaa0a56125a95";
-    hash = "sha256-nnqBRQ1A4o9OipcLQ3TUWrjNKakesjTJbB0nzgRzrWE=";
+    rev = "c7f129fedef8c576c3399e20defcb32ad16fad36";
+    hash = "sha256-myPgcOTXtfii5s9MGXZTv8AhfOppN5PGkJAlwrLZnxc=";
   };
 
   # Calling syslinux on a FAT image isn't going to work on Aarch64.
