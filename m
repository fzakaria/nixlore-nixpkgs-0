From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnmic: 0.48.0 -> 0.50.0
Date: Sun, 20 Sep 2026 11:11:40 +0000
Message-ID: <565209.patch.8b8116a1058e@nixpkgs.nixlore.dev>
In-Reply-To: <565209@nixpkgs.nixlore.dev>
References: <565209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565209/commits/8b8116a1058e2abe40466fc4049ac0c38791e245
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gn/gnmic/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gn/gnmic/package.nix b/pkgs/by-name/gn/gnmic/package.nix
index 5ad78bf43458..dab20efe2195 100644
--- a/pkgs/by-name/gn/gnmic/package.nix
+++ b/pkgs/by-name/gn/gnmic/package.nix
@@ -9,16 +9,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "gnmic";
-  version = "0.48.0";
+  version = "0.50.0";
 
   src = fetchFromGitHub {
     owner = "openconfig";
     repo = "gnmic";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-z8+pQvK53FpeBla08TS8kGmDV+nyaliW9KBl/0ZNygM=";
+    hash = "sha256-tfBI5+Di6Fs+jzLJp79z555CYaBrNhBe2Amw+pjlbbs=";
   };
 
-  vendorHash = "sha256-S+WluooN6Ob5Usvf+Vc6sExCCK8g350WGis1aW6Ejr4=";
+  vendorHash = "sha256-zDInB+i5AzpLQkriTEYA8ccpAzkGcaUUVOvAozFfzjM=";
 
   ldflags = [
     "-s"
