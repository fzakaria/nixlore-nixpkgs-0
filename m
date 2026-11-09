From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ccache: 4.14.2 -> 4.14.3
Date: Mon, 09 Nov 2026 14:44:53 +0000
Message-ID: <585508.patch.77b4a2a412a3@nixpkgs.nixlore.dev>
In-Reply-To: <585508@nixpkgs.nixlore.dev>
References: <585508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585508/commits/77b4a2a412a36c7d551a15c81cbe042054f5e737
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cc/ccache/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/cc/ccache/package.nix b/pkgs/by-name/cc/ccache/package.nix
index 9f1566d9884f..e16badf5a442 100644
--- a/pkgs/by-name/cc/ccache/package.nix
+++ b/pkgs/by-name/cc/ccache/package.nix
@@ -24,7 +24,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "ccache";
-  version = "4.14.2";
+  version = "4.14.3";
 
   src = fetchFromGitHub {
     owner = "ccache";
@@ -43,7 +43,7 @@ stdenv.mkDerivation (finalAttrs: {
         exit 1
       fi
     '';
-    hash = "sha256-DGanom9sfn/UoBJAlvyViusZyc+7c9v0UKwIr8IvYrk=";
+    hash = "sha256-Av+tpeJBnwZqqX4Ag6Kwpnby4mTgMH91+Y4WLLur/Iw=";
   };
 
   outputs = [
