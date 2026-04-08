From: "Puneet Matharu" <puneet.matharu@hotmail.co.uk>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_3/3]_cmakefmt:_0.2.0_=E2=86=92_0.3.0?=
Date: Wed, 08 Apr 2026 16:36:24 +0000
Message-ID: <507994.patch.0a0701198fdd@nixpkgs.nixlore.dev>
In-Reply-To: <507994@nixpkgs.nixlore.dev>
References: <507994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507994/commits/0a0701198fdd2efa995a075e6bf3cfec5e85270d
X-GitHub-Login: puneetmatharu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cm/cmakefmt/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/cm/cmakefmt/package.nix b/pkgs/by-name/cm/cmakefmt/package.nix
index 19b697f22161..451848839cbd 100644
--- a/pkgs/by-name/cm/cmakefmt/package.nix
+++ b/pkgs/by-name/cm/cmakefmt/package.nix
@@ -8,28 +8,28 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "cmakefmt";
-  version = "0.2.0";
+  version = "0.3.0";
 
   src =
     if stdenv.hostPlatform.system == "x86_64-linux" then
       fetchurl {
         url = "https://github.com/cmakefmt/cmakefmt/releases/download/v${finalAttrs.version}/cmakefmt-${finalAttrs.version}-x86_64-unknown-linux-musl.tar.gz";
-        hash = "sha256-Ps/6tIObs97gTbwJIkAbNsL/fVAW5Of2DP+PrmWhlIE=";
+        hash = "sha256-uEIHVzgyvxlDxN742rojQ4dqFibTQTYNnrCbwwJUY8Y=";
       }
     else if stdenv.hostPlatform.system == "aarch64-linux" then
       fetchurl {
         url = "https://github.com/cmakefmt/cmakefmt/releases/download/v${finalAttrs.version}/cmakefmt-${finalAttrs.version}-aarch64-unknown-linux-gnu.tar.gz";
-        hash = "sha256-VWLw4MHegWfLnjKIBDlKpYO3e3rvApAEE2vD9yRGPew=";
+        hash = "sha256-ezWjOov9G67UIFCkF/2RkSuGKidw2A7gAKTJbBszCNA=";
       }
     else if stdenv.hostPlatform.system == "x86_64-darwin" then
       fetchurl {
         url = "https://github.com/cmakefmt/cmakefmt/releases/download/v${finalAttrs.version}/cmakefmt-${finalAttrs.version}-x86_64-apple-darwin.tar.gz";
-        hash = "sha256-4L1cAECf9MMiAUCnwfSc71py5ldUCfeCiXtAQ0/oOns=";
+        hash = "sha256-Nc7ZOfJNW/qRlfPseg1ZPYSRSKg4ynnkJ8u/Jd40RCA=";
       }
     else if stdenv.hostPlatform.system == "aarch64-darwin" then
       fetchurl {
         url = "https://github.com/cmakefmt/cmakefmt/releases/download/v${finalAttrs.version}/cmakefmt-${finalAttrs.version}-aarch64-apple-darwin.tar.gz";
-        hash = "sha256-RoNHwgt2TJi1rkMzrfMT+AlUSjHY+bLQyXJIKGm2n68=";
+        hash = "sha256-4qpTmVX8JzsJwWJVkWiUGRS3aoWVZuvzHiIPltJhTJg=";
       }
     else
       throw "cmakefmt: unsupported system ${stdenv.hostPlatform.system}";
