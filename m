From: "Conor" <conorboyle07@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nftables: drop unneeded dependency on libpcap
Date: Sat, 24 Oct 2026 21:01:34 +0000
Message-ID: <578498.patch.bb3c35c947f0@nixpkgs.nixlore.dev>
In-Reply-To: <578498@nixpkgs.nixlore.dev>
References: <578498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578498/commits/bb3c35c947f0cea3c6a1732c143bfba347cd1c7c
X-GitHub-Login: chocoblocko9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/nftables/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/os-specific/linux/nftables/default.nix b/pkgs/os-specific/linux/nftables/default.nix
index 6ba71a0b4b8b..09b3df4ded74 100644
--- a/pkgs/os-specific/linux/nftables/default.nix
+++ b/pkgs/os-specific/linux/nftables/default.nix
@@ -12,7 +12,6 @@
   docbook_xsl,
   libmnl,
   libnftnl,
-  libpcap,
   gmp,
   jansson,
   autoreconfHook,
@@ -59,7 +58,6 @@ stdenv.mkDerivation rec {
   buildInputs = [
     libmnl
     libnftnl
-    libpcap
     gmp
     jansson
   ]
