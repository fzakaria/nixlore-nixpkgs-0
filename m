From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vgmtools: 0.1-unstable-2025-08-20 -> 0.1-unstable-2025-10-22
Date: Fri, 24 Oct 2025 23:26:22 +0000
Message-ID: <455399.patch.d4f70867612c@nixpkgs.nixlore.dev>
In-Reply-To: <455399@nixpkgs.nixlore.dev>
References: <455399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455399/commits/d4f70867612c2f3a0b159366a0fa490cc929804b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vg/vgmtools/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/vg/vgmtools/package.nix b/pkgs/by-name/vg/vgmtools/package.nix
index f71bec903e13..ce0e16aadba4 100644
--- a/pkgs/by-name/vg/vgmtools/package.nix
+++ b/pkgs/by-name/vg/vgmtools/package.nix
@@ -9,13 +9,13 @@
 
 stdenv.mkDerivation {
   pname = "vgmtools";
-  version = "0.1-unstable-2025-08-20";
+  version = "0.1-unstable-2025-10-22";
 
   src = fetchFromGitHub {
     owner = "vgmrips";
     repo = "vgmtools";
-    rev = "7e071f9fff11031e6bbe3ccc73d180be08727804";
-    hash = "sha256-GTdMLDGVAeV4aIrnKYc/NE1FVU5DS1TspeTcx4qwUQA=";
+    rev = "606db7fa229389b80bccb4c6e28b3d71dfddc984";
+    hash = "sha256-kOkBIN1/FG6snpriLiu8ZMqGa2MXOC79zUZwGrMyk/A=";
   };
 
   nativeBuildInputs = [
