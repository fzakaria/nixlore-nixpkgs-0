From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cleanuparr: 2.11.2 -> 2.11.3
Date: Sun, 06 Dec 2026 17:28:15 +0000
Message-ID: <598382.patch.4cea2791cf0d@nixpkgs.nixlore.dev>
In-Reply-To: <598382@nixpkgs.nixlore.dev>
References: <598382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598382/commits/4cea2791cf0d4b174aefbe84ef0423b7f821c046
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/cleanuparr/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/cl/cleanuparr/package.nix b/pkgs/by-name/cl/cleanuparr/package.nix
index 6f475620a53a..1b911e93f415 100644
--- a/pkgs/by-name/cl/cleanuparr/package.nix
+++ b/pkgs/by-name/cl/cleanuparr/package.nix
@@ -13,7 +13,7 @@
 }:
 buildDotnetModule (finalAttrs: {
   pname = "cleanuparr";
-  version = "2.11.2";
+  version = "2.11.3";
 
   strictDeps = true;
   __structuredAttrs = true;
@@ -22,7 +22,7 @@ buildDotnetModule (finalAttrs: {
     owner = "Cleanuparr";
     repo = "Cleanuparr";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-KMa8ePF682GnXRLuTL9SXYjLJDz14v5Geglk1vFL6vw=";
+    hash = "sha256-q6kD1ycuVsM+90I6kWRpVpEGStEYGWE6Snhc2gUdIwM=";
   };
 
   dotnet-sdk = dotnetCorePackages.sdk_10_0;
