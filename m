From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] warpgate: 0.30.0 -> 0.30.4
Date: Thu, 12 Nov 2026 04:48:03 +0000
Message-ID: <587022.patch.007d381040c8@nixpkgs.nixlore.dev>
In-Reply-To: <587022@nixpkgs.nixlore.dev>
References: <587022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587022/commits/007d381040c8957985ce24250630ab64687828c2
X-GitHub-Login: alemonmk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit e116774339c85b3e95e7d14cb8ab7ee58246a2c8)
---
 pkgs/by-name/wa/warpgate/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/wa/warpgate/package.nix b/pkgs/by-name/wa/warpgate/package.nix
index 2c61de8c94b0..6b9e85b68a10 100644
--- a/pkgs/by-name/wa/warpgate/package.nix
+++ b/pkgs/by-name/wa/warpgate/package.nix
@@ -39,16 +39,16 @@ rustPlatform.buildRustPackage (
   in
   {
     pname = "warpgate";
-    version = "0.30.0";
+    version = "0.30.4";
 
     src = fetchFromGitHub {
       owner = "warp-tech";
       repo = "warpgate";
       tag = "v${finalAttrs.version}";
-      hash = "sha256-kWBCKSBK7gAvO3x7l47CNoyQ0K9eY9d3Fq1fM95qAWQ=";
+      hash = "sha256-pj2nGp/7QK7es45RKhJAFBdyUQFS/8C58Kag5n7wHNg=";
     };
 
-    cargoHash = "sha256-SZyw188Ut/FQ8H+NqzKoMiTLxggymGuxL0QqD3WmPyA=";
+    cargoHash = "sha256-zq3HwcJZ6PiC716Qdc0aq+yu5XfV09dPXlt415v0xI8=";
 
     patches = [
       (replaceVars ./hardcode-version.patch { inherit (finalAttrs) version; })
