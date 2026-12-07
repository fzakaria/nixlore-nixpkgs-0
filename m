From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] air: 1.67.4 -> 1.67.5
Date: Mon, 07 Dec 2026 00:44:37 +0000
Message-ID: <598524.patch.2a885d113468@nixpkgs.nixlore.dev>
In-Reply-To: <598524@nixpkgs.nixlore.dev>
References: <598524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598524/commits/2a885d11346805049d51100cc50a857b95c8daf1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ai/air/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ai/air/package.nix b/pkgs/by-name/ai/air/package.nix
index 246dfd56271d..4e256fd1b3f5 100644
--- a/pkgs/by-name/ai/air/package.nix
+++ b/pkgs/by-name/ai/air/package.nix
@@ -6,16 +6,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "air";
-  version = "1.67.4";
+  version = "1.67.5";
 
   src = fetchFromGitHub {
     owner = "air-verse";
     repo = "air";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ybTUsSdOCqspqAIE5zzW/QZ0toPj/MnL4d3liOcEqjM=";
+    hash = "sha256-wBMIeejbGBHc1w2Nijf+x5wHvELK2tz3vApZGxgFYKw=";
   };
 
-  vendorHash = "sha256-LzIo4Y98BTRkVo6IwovpA851LkMOkYLDxlOoN4OkqSM=";
+  vendorHash = "sha256-R195hxsjWdl4XeHRpnxs/r+hORNFtyHoQRf8cKeEAiY=";
 
   ldflags = [
     "-s"
