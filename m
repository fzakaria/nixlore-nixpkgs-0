From: "Thore Sommer" <thore.sommer@tum.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] dpdk: add intel-ipsec-mb as dependency
Date: Fri, 24 Oct 2025 08:51:15 +0000
Message-ID: <455170.patch.4fd550b3eabd@nixpkgs.nixlore.dev>
In-Reply-To: <455170@nixpkgs.nixlore.dev>
References: <455170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455170/commits/4fd550b3eabd0fce718dc90e2d9a526662df762b
X-GitHub-Login: THS-on
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

intel-ipsec-mb for some of the cryptodev features
---
 pkgs/by-name/dp/dpdk/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/dp/dpdk/package.nix b/pkgs/by-name/dp/dpdk/package.nix
index 502a87814de9..74c2b4a34cd1 100644
--- a/pkgs/by-name/dp/dpdk/package.nix
+++ b/pkgs/by-name/dp/dpdk/package.nix
@@ -11,6 +11,7 @@
   libbpf,
   zlib,
   elfutils,
+  intel-ipsec-mb,
   jansson,
   openssl,
   libpcap,
@@ -54,6 +55,7 @@ stdenv.mkDerivation rec {
     jansson
     libbpf
     elfutils
+    intel-ipsec-mb
     libpcap
     numactl
     openssl.dev
