From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libresplit: 0-unstable-2025-11-11 -> 0-unstable-2025-11-15
Date: Thu, 20 Nov 2025 10:27:52 +0000
Message-ID: <463437.patch.5cd638c340bd@nixpkgs.nixlore.dev>
In-Reply-To: <463437@nixpkgs.nixlore.dev>
References: <463437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463437/commits/5cd638c340bdfec77a5056715855e6a295526d82
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libresplit/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libresplit/package.nix b/pkgs/by-name/li/libresplit/package.nix
index 1aaf0ed208c8..cb9b06431a12 100644
--- a/pkgs/by-name/li/libresplit/package.nix
+++ b/pkgs/by-name/li/libresplit/package.nix
@@ -14,13 +14,13 @@
 
 gcc15Stdenv.mkDerivation {
   pname = "libresplit";
-  version = "0-unstable-2025-11-11";
+  version = "0-unstable-2025-11-15";
 
   src = fetchFromGitHub {
     owner = "LibreSplit";
     repo = "LibreSplit";
-    rev = "1a149e2d6d02c456e787bffc07b3c7ca67d7bd44";
-    hash = "sha256-EEYocgSKgQsGxJfyRYsfTGFmR8+TWPOLfOKjv6uXKuU=";
+    rev = "68cecf6a0784bdf697bc65f490f3ebd701bcd989";
+    hash = "sha256-T6g/8D/kgarlmstekFgY2Qt4OFpLivQtkU856jxAZ/Q=";
   };
 
   nativeBuildInputs = [
