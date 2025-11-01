From: "Dominic Wrege" <dominic.wrege001@stud.fh-dortmund.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] librewolf-bin-unwrapped: 143.0.4-1 -> 144.0.2-1
Date: Sat, 01 Nov 2025 18:56:45 +0000
Message-ID: <457605.patch.6f01f5f90543@nixpkgs.nixlore.dev>
In-Reply-To: <457605@nixpkgs.nixlore.dev>
References: <457605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457605/commits/6f01f5f90543292c6cb9753be9efa4402c291180
X-GitHub-Login: DominicWrege
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/librewolf-bin-unwrapped/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/li/librewolf-bin-unwrapped/package.nix b/pkgs/by-name/li/librewolf-bin-unwrapped/package.nix
index 1bd8a3242013..cc502bb8d90e 100644
--- a/pkgs/by-name/li/librewolf-bin-unwrapped/package.nix
+++ b/pkgs/by-name/li/librewolf-bin-unwrapped/package.nix
@@ -37,7 +37,7 @@ let
 
   pname = "librewolf-bin-unwrapped";
 
-  version = "143.0.4-1";
+  version = "144.0.2-1";
 in
 
 stdenv.mkDerivation {
@@ -47,9 +47,9 @@ stdenv.mkDerivation {
     url = "https://gitlab.com/api/v4/projects/44042130/packages/generic/librewolf/${version}/librewolf-${version}-${arch}-package.tar.xz";
     hash =
       {
-        i686-linux = "sha256-GKdnsh7nkXlZh8QYBUhmB003IqfPI1+KxogZCxmyiUY=";
-        x86_64-linux = "sha256-1ZwXfE13K8X/fhBs0ibFaM7A/bRDNbU4hpEGdZIjIRk=";
-        aarch64-linux = "sha256-ICxN/7gqFlqH910DTo+cbrM1AoioY2Jbp2U8AfNxGUg=";
+        i686-linux = "sha256-F98nNrUyEUPtTFglmL8Ae9wAOv1PX8gop1sIpDdQ1xY=";
+        x86_64-linux = "sha256-Is2lmwNi/IydywBRlGNhAvAGBYCdB8S7NXEMCB9ih5o=";
+        aarch64-linux = "sha256-LHwH6h47ImUsubYwt2jV0/C4Y9ufj4P8BCHB8Rp9gGY=";
       }
       .${stdenv.hostPlatform.system} or throwSystem;
   };
