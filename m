From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] x16-rom: 48 -> 49
Date: Mon, 24 Nov 2025 08:23:51 +0000
Message-ID: <464498.patch.b3e92a4edabb@nixpkgs.nixlore.dev>
In-Reply-To: <464498@nixpkgs.nixlore.dev>
References: <464498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464498/commits/b3e92a4edabb0fcfcdff3d165c91c8a5bc320a5e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/x1/x16/rom.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/x1/x16/rom.nix b/pkgs/by-name/x1/x16/rom.nix
index 2738c0378e4b..3bb195f19a3a 100644
--- a/pkgs/by-name/x1/x16/rom.nix
+++ b/pkgs/by-name/x1/x16/rom.nix
@@ -10,13 +10,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "x16-rom";
-  version = "48";
+  version = "49";
 
   src = fetchFromGitHub {
     owner = "X16Community";
     repo = "x16-rom";
     rev = "r${finalAttrs.version}";
-    hash = "sha256-MXt839wpPdGVFgf1CAqfmWEP2Ws+5uUFOI14vAdUTvk=";
+    hash = "sha256-GckKYgAa9pCsxzrsK3Ke8smQdCAT7bbQnW/sLGBIRNI=";
   };
 
   nativeBuildInputs = [
