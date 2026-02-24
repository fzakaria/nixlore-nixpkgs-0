From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] roswell: 24.10.115 -> 26.02.116
Date: Tue, 24 Feb 2026 02:20:48 +0000
Message-ID: <493527.patch.6b79489a844e@nixpkgs.nixlore.dev>
In-Reply-To: <493527@nixpkgs.nixlore.dev>
References: <493527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493527/commits/6b79489a844e3e242e258f09a74d02bbeaba700b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ro/roswell/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ro/roswell/package.nix b/pkgs/by-name/ro/roswell/package.nix
index 9d545119ac26..94290f6d5b13 100644
--- a/pkgs/by-name/ro/roswell/package.nix
+++ b/pkgs/by-name/ro/roswell/package.nix
@@ -11,13 +11,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "roswell";
-  version = "24.10.115";
+  version = "26.02.116";
 
   src = fetchFromGitHub {
     owner = "roswell";
     repo = "roswell";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-2aYA1AzRPXaM82Sh+dMiQJcOAD0rzwV09VyLy0oS6as=";
+    hash = "sha256-saKCLr1Nmzl+zcPbYSXt7o82hh6vYhACCfUUzEs/31E=";
   };
 
   patches = [
