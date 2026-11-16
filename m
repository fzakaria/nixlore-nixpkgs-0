From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hidapi: 0.15.0 -> 0.16.0
Date: Mon, 16 Nov 2026 01:42:29 +0000
Message-ID: <588845.patch.ae076e9916c9@nixpkgs.nixlore.dev>
In-Reply-To: <588845@nixpkgs.nixlore.dev>
References: <588845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588845/commits/ae076e9916c9fbf96de4f13698c89aa53f586791
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hi/hidapi/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/hi/hidapi/package.nix b/pkgs/by-name/hi/hidapi/package.nix
index fb694f53d0da..35c670b97352 100644
--- a/pkgs/by-name/hi/hidapi/package.nix
+++ b/pkgs/by-name/hi/hidapi/package.nix
@@ -11,13 +11,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "hidapi";
-  version = "0.15.0";
+  version = "0.16.0";
 
   src = fetchFromGitHub {
     owner = "libusb";
     repo = "hidapi";
     rev = "hidapi-${finalAttrs.version}";
-    sha256 = "sha256-o6IZRG42kTa7EQib9eaV1HGyjaGgeCabk+8fyQTm/0s=";
+    sha256 = "sha256-CR9aeSszuBOdLJAKLCksOcLhBjeqP8lqoamUOsak7dU=";
   };
 
   nativeBuildInputs = [
