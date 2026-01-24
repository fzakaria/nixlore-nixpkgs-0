From: =?utf-8?q?=C2=B7=F0=90=91=91=F0=90=91=B4=F0=90=91=95=F0=90=91=91?= =?utf-8?q?=F0=90=91=A9=F0=90=91=A4?= <toastal@posteo.net>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/3]_rootbar:_unstable-2020-11-13_=E2=86=92_unstable-202?= =?utf-8?q?4-08-07?=
Date: Sat, 24 Jan 2026 14:13:06 +0000
Message-ID: <483371.patch.8c5b212c3d5c@nixpkgs.nixlore.dev>
In-Reply-To: <483371@nixpkgs.nixlore.dev>
References: <483371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483371/commits/8c5b212c3d5cf8cf793428aeb01585fff375a987
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ro/rootbar/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ro/rootbar/package.nix b/pkgs/by-name/ro/rootbar/package.nix
index 9b0fc884bef4..bcc14a36cb2e 100644
--- a/pkgs/by-name/ro/rootbar/package.nix
+++ b/pkgs/by-name/ro/rootbar/package.nix
@@ -14,12 +14,12 @@
 
 stdenv.mkDerivation {
   pname = "rootbar";
-  version = "unstable-2020-11-13";
+  version = "unstable-2024-08-07";
 
   src = fetchhg {
     url = "https://hg.sr.ht/~scoopta/rootbar";
-    rev = "a018e10cfc5e";
-    sha256 = "sha256-t6oDIYCVaCxaYy4bS1vxESaFDNxsx5JQLQK77eVuafE=";
+    rev = "36333af9fd8d";
+    sha256 = "sha256-CpORCSJyHZhcK14EhjxoPt/h0026NU5J/kicL1dX96o=";
   };
 
   nativeBuildInputs = [
