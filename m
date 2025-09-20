From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dsdcc: 1.9.5 -> 1.9.6
Date: Sat, 20 Sep 2025 17:20:29 +0000
Message-ID: <444706.patch.8442767ab0df@nixpkgs.nixlore.dev>
In-Reply-To: <444706@nixpkgs.nixlore.dev>
References: <444706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444706/commits/8442767ab0dffb38bbab4af1554e2d2acf505979
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ds/dsdcc/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ds/dsdcc/package.nix b/pkgs/by-name/ds/dsdcc/package.nix
index 421da5890b80..3a4177da5e78 100644
--- a/pkgs/by-name/ds/dsdcc/package.nix
+++ b/pkgs/by-name/ds/dsdcc/package.nix
@@ -10,13 +10,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "dsdcc";
-  version = "1.9.5";
+  version = "1.9.6";
 
   src = fetchFromGitHub {
     owner = "f4exb";
     repo = "dsdcc";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-DMCk29O2Lmt2tjo6j5e4ZdZeDL3ZFUh66Sm6TGrIaeU=";
+    hash = "sha256-4wSf4pOEheuhW4ReEDo5i3poiHMC0wgSUk2lXBYWjOs=";
   };
 
   nativeBuildInputs = [
