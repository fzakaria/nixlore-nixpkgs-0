From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] flintlock: 0.15.2 -> 0.16.0
Date: Sun, 04 Oct 2026 06:11:39 +0000
Message-ID: <570075.patch.c9cd5bc89aca@nixpkgs.nixlore.dev>
In-Reply-To: <570075@nixpkgs.nixlore.dev>
References: <570075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570075/commits/c9cd5bc89aca5a5116eb1cf9e45d2c7b5d79412c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fl/flintlock/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fl/flintlock/package.nix b/pkgs/by-name/fl/flintlock/package.nix
index 35f31e98c886..3dcf12f11de9 100644
--- a/pkgs/by-name/fl/flintlock/package.nix
+++ b/pkgs/by-name/fl/flintlock/package.nix
@@ -11,16 +11,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "flintlock";
-  version = "0.15.2";
+  version = "0.16.0";
 
   src = fetchFromGitHub {
     owner = "liquidmetal-dev";
     repo = "flintlock";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-tHq5yikhDsOYw6IOugmRPVs581+inwDrvLPuOOwig3k=";
+    sha256 = "sha256-7Hdbao/ZqN3jqPQW3ZWlzEY+NBEP4Hf1UuO+Y42OIuM=";
   };
 
-  vendorHash = "sha256-cITGlNpWoR78R6DcFsh1mieGeNLhd9L6Ap4XB0orNUk=";
+  vendorHash = "sha256-siKv10uL8ODaMenK3H1TTiPvRr3dOOqhILysH0fZCtw=";
 
   subPackages = [
     "cmd/flintlock-metrics"
