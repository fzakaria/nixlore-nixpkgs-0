From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gost: 3.3.2 -> 3.3.3
Date: Fri, 13 Nov 2026 02:32:59 +0000
Message-ID: <587474.patch.48efb679bd60@nixpkgs.nixlore.dev>
In-Reply-To: <587474@nixpkgs.nixlore.dev>
References: <587474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587474/commits/48efb679bd609c58a9bc92f01f9158933c2bc5ce
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/gost/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/go/gost/package.nix b/pkgs/by-name/go/gost/package.nix
index d93b0c80631d..264336a41c61 100644
--- a/pkgs/by-name/go/gost/package.nix
+++ b/pkgs/by-name/go/gost/package.nix
@@ -9,16 +9,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "gost";
-  version = "3.3.2";
+  version = "3.3.3";
 
   src = fetchFromGitHub {
     owner = "go-gost";
     repo = "gost";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-5B2uMhbrgSsSq1AJJPs2P5huwe6NTPMVyjgIA2cxOVE=";
+    hash = "sha256-HJydNHPjp89N8KgNBw/VuvkXlm0UEl3jsWOq6+83rPQ=";
   };
 
-  vendorHash = "sha256-bydm+h0DY/e3hHPrZVMV9mdAOXyTRKZodps7tJ6yAIw=";
+  vendorHash = "sha256-txwNfFrm3/3HJ2vW3fBkmTKWXGDQUta5rWPl6DZjkBA=";
 
   # Based on ldflags in upstream's .goreleaser.yaml
   ldflags = [
