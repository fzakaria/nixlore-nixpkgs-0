From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libmamba: 2.4.0 -> 2.5.0
Date: Mon, 12 Jan 2026 14:14:26 +0000
Message-ID: <479361.patch.9b20febd999d@nixpkgs.nixlore.dev>
In-Reply-To: <479361@nixpkgs.nixlore.dev>
References: <479361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479361/commits/9b20febd999de0ca7a0ddb53e21fa7d2e7367ddd
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libmamba/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libmamba/package.nix b/pkgs/by-name/li/libmamba/package.nix
index bd063f6cee84..79c49c752817 100644
--- a/pkgs/by-name/li/libmamba/package.nix
+++ b/pkgs/by-name/li/libmamba/package.nix
@@ -21,13 +21,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libmamba";
-  version = "2.4.0";
+  version = "2.5.0";
 
   src = fetchFromGitHub {
     owner = "mamba-org";
     repo = "mamba";
     tag = finalAttrs.version;
-    hash = "sha256-ojcAS5NYAhklACrBkmSHRPNiVLjUR/umll0vhoFnFBs=";
+    hash = "sha256-KoZUF2Y0LacjLYd8J4sRbY9R7bfeZDYzOOSWEz7uu7k=";
   };
 
   nativeBuildInputs = [
