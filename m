From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] valhalla: 3.9.0 -> 3.9.1
Date: Tue, 13 Oct 2026 11:15:25 +0000
Message-ID: <573562.patch.a950828a433e@nixpkgs.nixlore.dev>
In-Reply-To: <573562@nixpkgs.nixlore.dev>
References: <573562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573562/commits/a950828a433e6f78dc379e4e2198f567f866e792
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/va/valhalla/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/va/valhalla/package.nix b/pkgs/by-name/va/valhalla/package.nix
index 73f240c6e051..f5e05ed9a1f5 100644
--- a/pkgs/by-name/va/valhalla/package.nix
+++ b/pkgs/by-name/va/valhalla/package.nix
@@ -29,13 +29,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "valhalla";
-  version = "3.9.0";
+  version = "3.9.1";
 
   src = fetchFromGitHub {
     owner = "valhalla";
     repo = "valhalla";
     tag = finalAttrs.version;
-    hash = "sha256-dr7F7tuqpSfDnH7Ays58vKoCysepZkPSIerMweMErH4=";
+    hash = "sha256-qgp4lkZ414fe5/X88e8po3ynygcoUN3UM+R1hbz00WY=";
     fetchSubmodules = true;
   };
 
