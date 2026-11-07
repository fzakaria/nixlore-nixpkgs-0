From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 054/100] gost: 3.3.1 -> 3.3.2
Date: Sat, 07 Nov 2026 17:47:55 +0000
Message-ID: <584605.patch.d6c365d1c435@nixpkgs.nixlore.dev>
In-Reply-To: <584605@nixpkgs.nixlore.dev>
References: <584605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584605/commits/d6c365d1c4355cee3fdeb3c94aca51140691e5c8
X-GitHub-Login: HotelLima521
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit d0993e041e321f648152c53ddc71f21f18b2849f)
---
 pkgs/by-name/go/gost/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/go/gost/package.nix b/pkgs/by-name/go/gost/package.nix
index 08ec0a6c3009..d93b0c80631d 100644
--- a/pkgs/by-name/go/gost/package.nix
+++ b/pkgs/by-name/go/gost/package.nix
@@ -9,16 +9,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "gost";
-  version = "3.3.1";
+  version = "3.3.2";
 
   src = fetchFromGitHub {
     owner = "go-gost";
     repo = "gost";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-4c6x4NlAr79o7djGpyuLYg40VH3M3hp9MBQWLfPqzGQ=";
+    hash = "sha256-5B2uMhbrgSsSq1AJJPs2P5huwe6NTPMVyjgIA2cxOVE=";
   };
 
-  vendorHash = "sha256-KBOBJVkM2spogyGiLbnZMyZIJLohs1fwrQyKxJEuqnA=";
+  vendorHash = "sha256-bydm+h0DY/e3hHPrZVMV9mdAOXyTRKZodps7tJ6yAIw=";
 
   # Based on ldflags in upstream's .goreleaser.yaml
   ldflags = [
