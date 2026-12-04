From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] azurehound: 3.1.3 -> 3.1.4
Date: Fri, 04 Dec 2026 00:58:25 +0000
Message-ID: <597286.patch.1f6a1f26eee8@nixpkgs.nixlore.dev>
In-Reply-To: <597286@nixpkgs.nixlore.dev>
References: <597286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597286/commits/1f6a1f26eee8aeafce97a821c92b98dbfae8b541
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/az/azurehound/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/az/azurehound/package.nix b/pkgs/by-name/az/azurehound/package.nix
index 9ce10aa7f2be..2f35a47dd764 100644
--- a/pkgs/by-name/az/azurehound/package.nix
+++ b/pkgs/by-name/az/azurehound/package.nix
@@ -8,13 +8,13 @@
 
 buildGo127Module (finalAttrs: {
   pname = "azurehound";
-  version = "3.1.3";
+  version = "3.1.4";
 
   src = fetchFromGitHub {
     owner = "SpecterOps";
     repo = "AzureHound";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ny+yShWpL2OvZ5m1uehQADwj1oKPAt+/fefsztiaNVs=";
+    hash = "sha256-eZHLZ9Ntno11FDPL/fjP4Hv0vSZTrXSLRJRZHXMmlH4=";
   };
 
   vendorHash = "sha256-buRaFYHQwaqVRig+94rLJ0rCSDV2ohb9HNUPxyIIq1g=";
