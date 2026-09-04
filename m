From: "ccicnce113424" <ccicnce113424@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] egl-gbm: 1.1.3 -> 1.1.4
Date: Fri, 04 Sep 2026 17:24:48 +0000
Message-ID: <559965.patch.7ba5e7cab578@nixpkgs.nixlore.dev>
In-Reply-To: <559965@nixpkgs.nixlore.dev>
References: <559965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559965/commits/7ba5e7cab578a1c2159fa9cc73918c69d11015e4
X-GitHub-Login: ccicnce113424
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/eg/egl-gbm/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/eg/egl-gbm/package.nix b/pkgs/by-name/eg/egl-gbm/package.nix
index bda8f607105a..6eeefb5f7b28 100644
--- a/pkgs/by-name/eg/egl-gbm/package.nix
+++ b/pkgs/by-name/eg/egl-gbm/package.nix
@@ -14,13 +14,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "egl-gbm";
-  version = "1.1.3";
+  version = "1.1.4";
 
   src = fetchFromGitHub {
     owner = "NVIDIA";
     repo = "egl-gbm";
     tag = finalAttrs.version;
-    hash = "sha256-OoHgvFbyd6JakSKyN7N97FMJHNYV1spj7zy3f1g/PN0=";
+    hash = "sha256-98NyUMpEN2uBSMnX2FTQvtn+RNpsVYOjgTagbcaPMME=";
   };
 
   depsBuildBuild = [
