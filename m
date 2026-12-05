From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hugo: 0.170.0 -> 0.171.0
Date: Sat, 05 Dec 2026 09:43:47 +0000
Message-ID: <597867.patch.7b13ca309f8f@nixpkgs.nixlore.dev>
In-Reply-To: <597867@nixpkgs.nixlore.dev>
References: <597867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597867/commits/7b13ca309f8f3cb92ac34d35438d71ba17b6466b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hu/hugo/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/hu/hugo/package.nix b/pkgs/by-name/hu/hugo/package.nix
index 085a235c0ddb..73512fe8b9e6 100644
--- a/pkgs/by-name/hu/hugo/package.nix
+++ b/pkgs/by-name/hu/hugo/package.nix
@@ -11,16 +11,16 @@
 
 buildGo127Module (finalAttrs: {
   pname = "hugo";
-  version = "0.170.0";
+  version = "0.171.0";
 
   src = fetchFromGitHub {
     owner = "gohugoio";
     repo = "hugo";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-jLREJfdGUQkrhYu7UEEpyOy1JYFrHaOXyWf59s40hAA=";
+    hash = "sha256-9/X/mOJWbxSdjB41xisTtIuj7tvVV4gM684q/0Rm1TA=";
   };
 
-  vendorHash = "sha256-J3XAXt/YprXvAIdZuTzPGwYE3Si/y/uYR67WRF45s7o=";
+  vendorHash = "sha256-TGGLTuqhuwhiLflTEsWTQI+15KNsCtg+/3AKMcMvGNM=";
 
   checkFlags =
     let
