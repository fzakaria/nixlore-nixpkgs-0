From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gbsplay: 0.0.100 -> 0.0.102
Date: Fri, 14 Nov 2025 01:20:43 +0000
Message-ID: <461427.patch.bd2b1a321a0e@nixpkgs.nixlore.dev>
In-Reply-To: <461427@nixpkgs.nixlore.dev>
References: <461427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461427/commits/bd2b1a321a0e5d2d61c0eeb02f3e06d969aaf2a3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gb/gbsplay/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gb/gbsplay/package.nix b/pkgs/by-name/gb/gbsplay/package.nix
index 5f7c21ffe083..3c1eae01e586 100644
--- a/pkgs/by-name/gb/gbsplay/package.nix
+++ b/pkgs/by-name/gb/gbsplay/package.nix
@@ -9,13 +9,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "gbsplay";
-  version = "0.0.100";
+  version = "0.0.102";
 
   src = fetchFromGitHub {
     owner = "mmitch";
     repo = "gbsplay";
     tag = finalAttrs.version;
-    hash = "sha256-vsfpBhx3bNs6hQDO+xAPWFsf8L8fMtfdU5XKjF/r6PA=";
+    hash = "sha256-kjIjJVenemlUGptEFQhm3wxhbjlYdqKGDWhGdTtGUI4=";
   };
 
   configureFlags = [
