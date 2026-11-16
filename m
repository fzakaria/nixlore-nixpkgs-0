From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] moji: 0.8.0 -> 0.8.1
Date: Mon, 16 Nov 2026 09:20:51 +0000
Message-ID: <588939.patch.85743e87b901@nixpkgs.nixlore.dev>
In-Reply-To: <588939@nixpkgs.nixlore.dev>
References: <588939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588939/commits/85743e87b901c89c5d8e75de56eea62884d5f0d5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mo/moji/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mo/moji/package.nix b/pkgs/by-name/mo/moji/package.nix
index 4ad4d2c9ac59..c69f963a7033 100644
--- a/pkgs/by-name/mo/moji/package.nix
+++ b/pkgs/by-name/mo/moji/package.nix
@@ -8,7 +8,7 @@
 
 buildGoModule (finalAttrs: {
   pname = "moji";
-  version = "0.8.0";
+  version = "0.8.1";
 
   __structuredAttrs = true;
 
@@ -16,7 +16,7 @@ buildGoModule (finalAttrs: {
     owner = "Microck";
     repo = "moji";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Of9Os3h7cvJIf3dfj4aD1TX9/4SGsuY4Hjm2Kh4c1rY=";
+    hash = "sha256-ATYzZSqqHAASJ1aMfUH6df/sRoDGbJfeknV824psoxg=";
   };
 
   vendorHash = "sha256-cCCwL7bqn+23YeLMiDEyCv+Gcu0xw068DgJDgaMb2tY=";
