From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/43] ovhcloud-cli: 0.17.1 -> 0.17.2
Date: Thu, 26 Nov 2026 08:15:03 +0000
Message-ID: <593487.patch.8d27c17768d2@nixpkgs.nixlore.dev>
In-Reply-To: <593487@nixpkgs.nixlore.dev>
References: <593487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593487/commits/8d27c17768d21dc03396324ed274c914a20c3486
X-GitHub-Login: MashyBasker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ov/ovhcloud-cli/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ov/ovhcloud-cli/package.nix b/pkgs/by-name/ov/ovhcloud-cli/package.nix
index 36011eab40b4..25c4c41d3fbe 100644
--- a/pkgs/by-name/ov/ovhcloud-cli/package.nix
+++ b/pkgs/by-name/ov/ovhcloud-cli/package.nix
@@ -9,7 +9,7 @@
 
 buildGo127Module (finalAttrs: {
   pname = "ovhcloud-cli";
-  version = "0.17.1";
+  version = "0.17.2";
 
   __structuredAttrs = true;
 
@@ -17,7 +17,7 @@ buildGo127Module (finalAttrs: {
     owner = "ovh";
     repo = "ovhcloud-cli";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-YTJDq+iaw1JY1OtLZ0qOPf6R4qm/EnPnaxEIo3TxUGc=";
+    hash = "sha256-fIO5Wtyt6jG4ttD/EUHEbutWGzvPRku5YlExNhhHxW4=";
   };
 
   vendorHash = "sha256-a3RnOhYC2oKV6y3sidHf1KfGAyk1l4Q5grhXzY+JSFc=";
