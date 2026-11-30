From: "Dave Seddon" <dave.seddon.ca@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] iperf2: 2.2.1 -> 2.2.2
Date: Mon, 30 Nov 2026 04:52:07 +0000
Message-ID: <595379.patch.9594c9bc5eed@nixpkgs.nixlore.dev>
In-Reply-To: <595379@nixpkgs.nixlore.dev>
References: <595379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595379/commits/9594c9bc5eed07ad50812498e7099e71e7237078
X-GitHub-Login: randomizedcoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Release notes: https://sourceforge.net/p/iperf2/code/ci/master/tree/doc/RELEASE_NOTES

Assisted-by: Claude Code (Claude Opus 5.5, Claude Fable 5.2)
Assisted-by: GLM 5.3 (review)
---
 pkgs/by-name/ip/iperf2/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ip/iperf2/package.nix b/pkgs/by-name/ip/iperf2/package.nix
index c82b1c3d3b20..bae56794c6f2 100644
--- a/pkgs/by-name/ip/iperf2/package.nix
+++ b/pkgs/by-name/ip/iperf2/package.nix
@@ -7,14 +7,14 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "iperf";
-  version = "2.2.1";
+  version = "2.2.2";
 
   strictDeps = true;
   __structuredAttrs = true;
 
   src = fetchurl {
     url = "mirror://sourceforge/iperf2/files/iperf-${finalAttrs.version}.tar.gz";
-    hash = "sha256-dUqwp+KAM9vqgTCO9CS8ffTW4v4xtgzFNrYbUf772Ps=";
+    hash = "sha256-QAjh3HzetoYFdH4R6VSlsl9GRqttcSB9l5rOxd59OFo=";
   };
 
   configureFlags = [ "--enable-fastsampling" ];
