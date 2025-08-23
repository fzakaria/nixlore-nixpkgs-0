From: "Nishimara" <me@nishimara.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zapret: 71 -> 71.4
Date: Sat, 23 Aug 2025 17:43:06 +0000
Message-ID: <436250.patch.a7c15865d079@nixpkgs.nixlore.dev>
In-Reply-To: <436250@nixpkgs.nixlore.dev>
References: <436250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436250/commits/a7c15865d079fbbb1e01c910c34606b6b0e55b63
X-GitHub-Login: Nishimara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/za/zapret/package.nix | 16 ++++------------
 1 file changed, 4 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/za/zapret/package.nix b/pkgs/by-name/za/zapret/package.nix
index 9f44fc65c395..9908898a71ef 100644
--- a/pkgs/by-name/za/zapret/package.nix
+++ b/pkgs/by-name/za/zapret/package.nix
@@ -8,15 +8,12 @@
   zlib,
   libnetfilter_queue,
   libnfnetlink,
-
-  iptables,
-  nftables,
-  gawk,
+  libmnl,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "zapret";
-  version = "71";
+  version = "71.4";
 
   src = fetchFromGitHub {
     owner = "bol-van";
@@ -30,7 +27,7 @@ stdenv.mkDerivation (finalAttrs: {
     '';
 
     tag = "v${finalAttrs.version}";
-    hash = "sha256-cwwj0xGEiR3sg2WheurtQo6Hy5JAARcZJNHEHMfAoOE=";
+    hash = "sha256-n7UasKtoQ4zfy2ho2vOREb0RPrDnhjYYbXcXTjelDvg=";
   };
 
   buildInputs = [
@@ -38,12 +35,7 @@ stdenv.mkDerivation (finalAttrs: {
     zlib
     libnetfilter_queue
     libnfnetlink
-  ];
-
-  nativeBuildInputs = [
-    iptables
-    nftables
-    gawk
+    libmnl
   ];
 
   preBuild = ''
