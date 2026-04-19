From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zkar: 1.5.1 -> 1.6.0
Date: Sun, 19 Apr 2026 12:43:10 +0000
Message-ID: <511382.patch.00a0c18b115b@nixpkgs.nixlore.dev>
In-Reply-To: <511382@nixpkgs.nixlore.dev>
References: <511382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511382/commits/00a0c18b115b86efefcbd77487601c709b0f2466
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/zk/zkar/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/zk/zkar/package.nix b/pkgs/by-name/zk/zkar/package.nix
index 3f3958b25c16..eea73a032e64 100644
--- a/pkgs/by-name/zk/zkar/package.nix
+++ b/pkgs/by-name/zk/zkar/package.nix
@@ -6,13 +6,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "zkar";
-  version = "1.5.1";
+  version = "1.6.0";
 
   src = fetchFromGitHub {
     owner = "phith0n";
     repo = "zkar";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-xnj3GOZoLPE/kyGgi5i2o61P7Snt0L0JRGHLGNQDLRI=";
+    hash = "sha256-7vpcfmUu/dmQILpO/WRtM92UrUMrZHBNWIM9CoH81as=";
   };
 
   vendorHash = "sha256-Eyi22d6RkIsg6S5pHXOqn6kULQ/mLeoaxSxxJJkMgIQ=";
