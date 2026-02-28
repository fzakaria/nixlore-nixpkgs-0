From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lms: 3.78.0 -> 3.79.0
Date: Sat, 28 Feb 2026 13:43:56 +0000
Message-ID: <495205.patch.3fcb06d18ab9@nixpkgs.nixlore.dev>
In-Reply-To: <495205@nixpkgs.nixlore.dev>
References: <495205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495205/commits/3fcb06d18ab90f175b4ff1a1118a9fd5fe526617
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lm/lms/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/lm/lms/package.nix b/pkgs/by-name/lm/lms/package.nix
index 3cdd7fc7ad21..411cc1dc62a2 100644
--- a/pkgs/by-name/lm/lms/package.nix
+++ b/pkgs/by-name/lm/lms/package.nix
@@ -22,13 +22,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "lms";
-  version = "3.78.0";
+  version = "3.79.0";
 
   src = fetchFromGitHub {
     owner = "epoupon";
     repo = "lms";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-uOijIipay4ncE8hP6vJG9vOGiD/Ad6WJHEQ7P1HKi/Y=";
+    hash = "sha256-X9up9m+cSZRgmlVJigdnKkhLTDZtZYTnFhFMs1PAgsM=";
   };
 
   strictDeps = true;
