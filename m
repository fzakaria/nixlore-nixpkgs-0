From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] v2ray: 5.49.0 -> 5.57.2
Date: Tue, 19 May 2026 11:18:57 +0000
Message-ID: <521902.patch.7919f10bded1@nixpkgs.nixlore.dev>
In-Reply-To: <521902@nixpkgs.nixlore.dev>
References: <521902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521902/commits/7919f10bded1d9940c0569e017a4a7b7939091e5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/v2/v2ray/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/v2/v2ray/package.nix b/pkgs/by-name/v2/v2ray/package.nix
index 9cbe1781c438..44846ab19ef4 100644
--- a/pkgs/by-name/v2/v2ray/package.nix
+++ b/pkgs/by-name/v2/v2ray/package.nix
@@ -16,18 +16,18 @@
 
 buildGoModule (finalAttrs: {
   pname = "v2ray-core";
-  version = "5.49.0";
+  version = "5.57.2";
 
   src = fetchFromGitHub {
     owner = "v2fly";
     repo = "v2ray-core";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-a1q/QJpXt3XJZwSteOf3+cQ2W7+KmMfknv1qaByg4Hc=";
+    hash = "sha256-Rl77fwVhysHlcOWBChGeiZzsSLFN9cHRE3blkpssx1I=";
   };
 
   # `nix-update` doesn't support `vendorHash` yet.
   # https://github.com/Mic92/nix-update/pull/95
-  vendorHash = "sha256-A45fCy9Ytm/zVLQEn1QbUumBYZVG+jbmSFWkS/yAJn4=";
+  vendorHash = "sha256-AqiizSoa7+fpz2oebEdVyyAa+eezLIUoZKy8+QHDTGc=";
 
   ldflags = [
     "-s"
