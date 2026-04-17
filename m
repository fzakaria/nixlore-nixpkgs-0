From: "Thomas Butter" <tbutter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] aws-c-cal: 0.9.2 -> 0.9.13
Date: Fri, 17 Apr 2026 20:01:20 +0000
Message-ID: <510998.patch.2e07bbaf6599@nixpkgs.nixlore.dev>
In-Reply-To: <510998@nixpkgs.nixlore.dev>
References: <510998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510998/commits/2e07bbaf6599278c5d00401e1fc6ab711353b051
X-GitHub-Login: tbutter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/aw/aws-c-cal/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/aw/aws-c-cal/package.nix b/pkgs/by-name/aw/aws-c-cal/package.nix
index 80864743fe78..107f0350d687 100644
--- a/pkgs/by-name/aw/aws-c-cal/package.nix
+++ b/pkgs/by-name/aw/aws-c-cal/package.nix
@@ -11,13 +11,13 @@
 stdenv.mkDerivation (finalAttrs: {
   pname = "aws-c-cal";
   # nixpkgs-update: no auto update
-  version = "0.9.2";
+  version = "0.9.13";
 
   src = fetchFromGitHub {
     owner = "awslabs";
     repo = "aws-c-cal";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-ufMoB71xebxO/Cu/xVQ3BMrcCgIlkG+MXH2Ru2i6uXo=";
+    hash = "sha256-EBy3TSEz97LMzP3XB2h1c/OkAdx4yRHHLMn+PmeURKs=";
   };
 
   nativeBuildInputs = [ cmake ];
@@ -40,6 +40,6 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://github.com/awslabs/aws-c-cal";
     license = lib.licenses.asl20;
     platforms = lib.platforms.unix;
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ tbutter ];
   };
 })
