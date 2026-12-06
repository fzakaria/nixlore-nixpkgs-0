From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kagen: 1.2.1 -> 1.3.0
Date: Sun, 06 Dec 2026 21:28:14 +0000
Message-ID: <598470.patch.4b35f18197a9@nixpkgs.nixlore.dev>
In-Reply-To: <598470@nixpkgs.nixlore.dev>
References: <598470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598470/commits/4b35f18197a9ce1003df8111da30fbf74423c22b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ka/kagen/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ka/kagen/package.nix b/pkgs/by-name/ka/kagen/package.nix
index ba4a75d8b779..37bef00113f4 100644
--- a/pkgs/by-name/ka/kagen/package.nix
+++ b/pkgs/by-name/ka/kagen/package.nix
@@ -17,7 +17,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "kagen";
-  version = "1.2.1";
+  version = "1.3.0";
 
   strictDeps = true;
   __structuredAttrs = true;
@@ -28,7 +28,7 @@ stdenv.mkDerivation (finalAttrs: {
     tag = "v${finalAttrs.version}";
     # use vendor libmorton and xxhash
     fetchSubmodules = true;
-    hash = "sha256-VLQxeI9EzeJEp1krlLPRSct3SQmAF8cj34u3fkmppQg=";
+    hash = "sha256-5GQcFXCi/t5BNy8qtjuzt1ntZXSCbCYAZp8tOH+mK2A=";
   };
 
   nativeBuildInputs = [
