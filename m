From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libpcap: 1.10.7 -> 1.11.1
Date: Thu, 08 Oct 2026 01:45:51 +0000
Message-ID: <571578.patch.c1d346d8265b@nixpkgs.nixlore.dev>
In-Reply-To: <571578@nixpkgs.nixlore.dev>
References: <571578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571578/commits/c1d346d8265bdbd058264a277671d7b1b0b81a01
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libpcap/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libpcap/package.nix b/pkgs/by-name/li/libpcap/package.nix
index cfd19f446756..237f9f4c846f 100644
--- a/pkgs/by-name/li/libpcap/package.nix
+++ b/pkgs/by-name/li/libpcap/package.nix
@@ -28,13 +28,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libpcap";
-  version = "1.10.7";
+  version = "1.11.1";
 
   __structuredAttrs = true;
 
   src = fetchurl {
     url = "https://www.tcpdump.org/release/libpcap-${finalAttrs.version}.tar.gz";
-    hash = "sha256-CzlKyQ28Cpg4/5dGjgXJyaPoc97CUUzVjbZdhZ0pbjE=";
+    hash = "sha256-eYWx0g/4LB44QRUDgEbgsVA0ZIxvRckuCGAdTuGzae0=";
   };
 
   outputs = [
