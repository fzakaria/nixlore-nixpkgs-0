From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] simpleitk: 2.5.6 -> 2.5.7
Date: Thu, 12 Nov 2026 05:40:22 +0000
Message-ID: <587035.patch.7f63ba2028bd@nixpkgs.nixlore.dev>
In-Reply-To: <587035@nixpkgs.nixlore.dev>
References: <587035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587035/commits/7f63ba2028bd1e9b4ed1d6565442cc61b72d91ad
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/si/simpleitk/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/si/simpleitk/package.nix b/pkgs/by-name/si/simpleitk/package.nix
index dd75e63fd2fd..c145c78e5de8 100644
--- a/pkgs/by-name/si/simpleitk/package.nix
+++ b/pkgs/by-name/si/simpleitk/package.nix
@@ -11,13 +11,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "simpleitk";
-  version = "2.5.6";
+  version = "2.5.7";
 
   src = fetchFromGitHub {
     owner = "SimpleITK";
     repo = "SimpleITK";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-yqlD1ymxCuGYWP79TidZL5+qLrNZ3ng2b8Cr2l8dV/g=";
+    hash = "sha256-5nalcovrQGhHA2NxP/nhjHG2ZlYoVeM3yf+KHp1BPV4=";
   };
 
   nativeBuildInputs = [
