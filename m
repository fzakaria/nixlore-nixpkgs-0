From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 058/100] orbiton: 2.74.6 -> 2.75.0
Date: Sat, 14 Nov 2026 01:43:33 +0000
Message-ID: <587931.patch.e8259794309c@nixpkgs.nixlore.dev>
In-Reply-To: <587931@nixpkgs.nixlore.dev>
References: <587931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587931/commits/e8259794309ccfef25a3daeadb4232b2ebde0c8d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/or/orbiton/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/or/orbiton/package.nix b/pkgs/by-name/or/orbiton/package.nix
index 28123535b62f..8207da97ddc8 100644
--- a/pkgs/by-name/or/orbiton/package.nix
+++ b/pkgs/by-name/or/orbiton/package.nix
@@ -12,13 +12,13 @@
 
 buildGoModule rec {
   pname = "orbiton";
-  version = "2.74.6";
+  version = "2.75.0";
 
   src = fetchFromGitHub {
     owner = "xyproto";
     repo = "orbiton";
     tag = "v${version}";
-    hash = "sha256-kSysajnrS5XbRE92IeYuhlDlGCfL7UEsY9/907BRmSY=";
+    hash = "sha256-qJL/ifYlm2LCy68FRr5m1fvIlkKLyBef6FWY1d54+4k=";
   };
 
   vendorHash = null;
