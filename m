From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 059/100] ovhcloud-cli: 0.16.0 -> 0.17.1
Date: Sat, 14 Nov 2026 01:43:34 +0000
Message-ID: <587931.patch.733b77975fe8@nixpkgs.nixlore.dev>
In-Reply-To: <587931@nixpkgs.nixlore.dev>
References: <587931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587931/commits/733b77975fe8337d1d1584c0109a8e07b282c462
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ov/ovhcloud-cli/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ov/ovhcloud-cli/package.nix b/pkgs/by-name/ov/ovhcloud-cli/package.nix
index 74e2d4c1a7af..36011eab40b4 100644
--- a/pkgs/by-name/ov/ovhcloud-cli/package.nix
+++ b/pkgs/by-name/ov/ovhcloud-cli/package.nix
@@ -9,7 +9,7 @@
 
 buildGo127Module (finalAttrs: {
   pname = "ovhcloud-cli";
-  version = "0.16.0";
+  version = "0.17.1";
 
   __structuredAttrs = true;
 
@@ -17,10 +17,10 @@ buildGo127Module (finalAttrs: {
     owner = "ovh";
     repo = "ovhcloud-cli";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-oo2/OUysEMptnrgqkciKbN/eYbZCf8DU7R+TSsD/m7g=";
+    hash = "sha256-YTJDq+iaw1JY1OtLZ0qOPf6R4qm/EnPnaxEIo3TxUGc=";
   };
 
-  vendorHash = "sha256-DdoWi2Ica8LvHHDLkjJNo+3yeLIYwtvX//YQZpfoVa0=";
+  vendorHash = "sha256-a3RnOhYC2oKV6y3sidHf1KfGAyk1l4Q5grhXzY+JSFc=";
 
   env.CGO_ENABLED = 0;
 
