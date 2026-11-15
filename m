From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] perkeep: 0.12 -> 0.12-unstable-2026-11-15
Date: Sun, 15 Nov 2026 16:37:03 +0000
Message-ID: <588658.patch.5566778e223f@nixpkgs.nixlore.dev>
In-Reply-To: <588658@nixpkgs.nixlore.dev>
References: <588658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588658/commits/5566778e223f3c269ac1f7a970d7ebbccc63dc1b
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fixes the build.
I tried patching instead, but the patch didn't apply and i didn't want to go patch hunting to find the patches that are needed for the build fixing patches to apply.
---
 pkgs/by-name/pe/perkeep/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/pe/perkeep/package.nix b/pkgs/by-name/pe/perkeep/package.nix
index 92746b822010..7d90b64c6d81 100644
--- a/pkgs/by-name/pe/perkeep/package.nix
+++ b/pkgs/by-name/pe/perkeep/package.nix
@@ -6,16 +6,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "perkeep";
-  version = "0.12";
+  version = "0.12-unstable-2026-11-15";
 
   src = fetchFromGitHub {
     owner = "perkeep";
     repo = "perkeep";
-    rev = "v${finalAttrs.version}";
-    hash = "sha256-mAVzgHDtCCYTds65qKzIJ+oqLbUQhhSdp6Sq0DA8zOA=";
+    rev = "257aaa416e0c99de48b743f08edb36bfe02b833a";
+    hash = "sha256-dzrNRSZaN3/kYL4VPdqqfmnamytJZv1GmBggtaq9F3s=";
   };
 
-  vendorHash = "sha256-FLRfpyYVoZgV5LS2DjLOnc28Z+1v/YAxwWrOPoIzHHk=";
+  vendorHash = "sha256-2aYMoL3tre12GqUFJBwe1xYZyFt40d4S6oRzGPiGCfw=";
 
   ldflags = [
     "-s"
