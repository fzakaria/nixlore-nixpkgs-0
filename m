From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libresplit: 0-unstable-2025-11-15 -> 0-unstable-2025-12-08
Date: Wed, 10 Dec 2025 04:38:45 +0000
Message-ID: <469496.patch.96dfa529dfa3@nixpkgs.nixlore.dev>
In-Reply-To: <469496@nixpkgs.nixlore.dev>
References: <469496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469496/commits/96dfa529dfa39d3627edcf68bc95a7009cac147f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libresplit/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libresplit/package.nix b/pkgs/by-name/li/libresplit/package.nix
index cb9b06431a12..2b7a598bdf87 100644
--- a/pkgs/by-name/li/libresplit/package.nix
+++ b/pkgs/by-name/li/libresplit/package.nix
@@ -14,13 +14,13 @@
 
 gcc15Stdenv.mkDerivation {
   pname = "libresplit";
-  version = "0-unstable-2025-11-15";
+  version = "0-unstable-2025-12-08";
 
   src = fetchFromGitHub {
     owner = "LibreSplit";
     repo = "LibreSplit";
-    rev = "68cecf6a0784bdf697bc65f490f3ebd701bcd989";
-    hash = "sha256-T6g/8D/kgarlmstekFgY2Qt4OFpLivQtkU856jxAZ/Q=";
+    rev = "38263d7f33cc2b26261f354090102deeeeb6f268";
+    hash = "sha256-33j5+6IBbEjXW17ZpbkYkLTO0411iZDGXLAK/5SKa+4=";
   };
 
   nativeBuildInputs = [
