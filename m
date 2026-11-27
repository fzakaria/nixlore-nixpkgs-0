From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] crush: 0.101.0 -> 0.103.0
Date: Fri, 27 Nov 2026 01:51:08 +0000
Message-ID: <593938.patch.dd88f1a1c0d8@nixpkgs.nixlore.dev>
In-Reply-To: <593938@nixpkgs.nixlore.dev>
References: <593938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593938/commits/dd88f1a1c0d89d9bea25c806a832b8416ce55f0d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cr/crush/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/cr/crush/package.nix b/pkgs/by-name/cr/crush/package.nix
index 3894cb2e98c8..7513ea8e4efe 100644
--- a/pkgs/by-name/cr/crush/package.nix
+++ b/pkgs/by-name/cr/crush/package.nix
@@ -13,16 +13,16 @@
 
 buildGo127Module (finalAttrs: {
   pname = "crush";
-  version = "0.101.0";
+  version = "0.103.0";
 
   src = fetchFromGitHub {
     owner = "charmbracelet";
     repo = "crush";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Rm+RadbyZJbnp8mdTFurNkNMgVJd5MeBdEbnuS3vqaM=";
+    hash = "sha256-DVKLsjeut2+q7LHHWIwpJXLacga8G/EaJBJmqBAi8Xs=";
   };
 
-  vendorHash = "sha256-MME0AeBNRUxiNE4sOx5E5VsdxlpP8mvFPtYYWSEoakM=";
+  vendorHash = "sha256-OajHilzqIsX0L/1kBgjlj2XwJilWv4kGl3ILZyPBaak=";
 
   ldflags = [
     "-s"
