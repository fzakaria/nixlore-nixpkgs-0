From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linux-gpib: 4.3.6 -> 4.3.7
Date: Mon, 06 Oct 2025 00:54:38 +0000
Message-ID: <448988.patch.ef55b9f3b634@nixpkgs.nixlore.dev>
In-Reply-To: <448988@nixpkgs.nixlore.dev>
References: <448988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448988/commits/ef55b9f3b63477b9d763cd679f0dc8897bdaac49
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/science/electronics/linux-gpib/common.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/science/electronics/linux-gpib/common.nix b/pkgs/applications/science/electronics/linux-gpib/common.nix
index e121c6c005f0..1e47424cce1f 100644
--- a/pkgs/applications/science/electronics/linux-gpib/common.nix
+++ b/pkgs/applications/science/electronics/linux-gpib/common.nix
@@ -4,12 +4,12 @@
   lib,
 }:
 rec {
-  version = "4.3.6";
+  version = "4.3.7";
   inherit pname;
 
   src = fetchurl {
     url = "mirror://sourceforge/project/linux-gpib/linux-gpib%20for%203.x.x%20and%202.6.x%20kernels/${version}/linux-gpib-${version}.tar.gz";
-    hash = "sha256-Gze4xrvkhEgn+J5Jhrycezjp2uhlD1v6aX0WGv4J2Jg=";
+    hash = "sha256-s/+BJgaGXIW1iwEqQhim/juC0XfIwKvHlcsi20HzrWg=";
   };
 
   unpackPhase = ''
