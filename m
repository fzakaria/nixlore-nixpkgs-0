From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jfrog-cli: 2.131.0 -> 2.134.0
Date: Sat, 21 Nov 2026 18:51:24 +0000
Message-ID: <591416.patch.eb528058ae00@nixpkgs.nixlore.dev>
In-Reply-To: <591416@nixpkgs.nixlore.dev>
References: <591416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591416/commits/eb528058ae00e59a4b414921f687d74ad0ce56f2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/jf/jfrog-cli/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/jf/jfrog-cli/package.nix b/pkgs/by-name/jf/jfrog-cli/package.nix
index 24cb8c0f29a8..8799ed0fff6a 100644
--- a/pkgs/by-name/jf/jfrog-cli/package.nix
+++ b/pkgs/by-name/jf/jfrog-cli/package.nix
@@ -9,17 +9,17 @@
 
 buildGoModule (finalAttrs: {
   pname = "jfrog-cli";
-  version = "2.131.0";
+  version = "2.134.0";
 
   src = fetchFromGitHub {
     owner = "jfrog";
     repo = "jfrog-cli";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-QIkw/t0Jf3KFhiqfX7/DQM7SWlBehL4t9g+FrUSvE/A=";
+    hash = "sha256-PE0p3j7Yl9JyS2aB9WuMBBX+Pq+7gznjqOg4BEM9R0I=";
   };
 
   proxyVendor = true;
-  vendorHash = "sha256-w3lzESIioNONI+SfFZ6aLK9jLlgyok6tYzgcqp66k40=";
+  vendorHash = "sha256-Agx9hR3Ab7AQCbT0y5lWwSZRSiluV1YhiJd45KT9Mkc=";
 
   checkFlags = "-skip=^(TestReleaseBundle|TestVisibilitySendUsage_RtCurl_E2E)";
 
