From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kubergrunt: 0.19.0 -> 0.19.1
Date: Thu, 05 Nov 2026 02:11:43 +0000
Message-ID: <583428.patch.3e64845410e8@nixpkgs.nixlore.dev>
In-Reply-To: <583428@nixpkgs.nixlore.dev>
References: <583428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583428/commits/3e64845410e8994016edbc963d19b2d05543eda0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ku/kubergrunt/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ku/kubergrunt/package.nix b/pkgs/by-name/ku/kubergrunt/package.nix
index 29caa6133c20..69179ade3ec6 100644
--- a/pkgs/by-name/ku/kubergrunt/package.nix
+++ b/pkgs/by-name/ku/kubergrunt/package.nix
@@ -6,16 +6,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "kubergrunt";
-  version = "0.19.0";
+  version = "0.19.1";
 
   src = fetchFromGitHub {
     owner = "gruntwork-io";
     repo = "kubergrunt";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-cLy+KpnDCGw1YpKrx5SCYh1eUjehAHTzAL9Y+a43+KM=";
+    sha256 = "sha256-mPHckpUFt5Gfnd8k2oSTSWKeJlFmWOIW2HDBstnvE+I=";
   };
 
-  vendorHash = "sha256-CNvYn/d26V0fqmPh2BbkzMgv3jWwWpGtOqowrND+igk=";
+  vendorHash = "sha256-WdjjmV72P5KpkRjQR/narJDp1JlunczN+DkZMzHqwgw=";
 
   # Disable tests since it requires network access and relies on the
   # presence of certain AWS infrastructure
