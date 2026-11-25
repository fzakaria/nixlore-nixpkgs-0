From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libfolia: 2.22 -> 2.23
Date: Wed, 25 Nov 2026 17:34:03 +0000
Message-ID: <593176.patch.b083c0f9e910@nixpkgs.nixlore.dev>
In-Reply-To: <593176@nixpkgs.nixlore.dev>
References: <593176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593176/commits/b083c0f9e91055d1ceef2812b460a8184970f49c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libfolia/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libfolia/package.nix b/pkgs/by-name/li/libfolia/package.nix
index 5269e5c5a101..e7ec14c607b9 100644
--- a/pkgs/by-name/li/libfolia/package.nix
+++ b/pkgs/by-name/li/libfolia/package.nix
@@ -17,13 +17,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libfolia";
-  version = "2.22";
+  version = "2.23";
 
   src = fetchFromGitHub {
     owner = "LanguageMachines";
     repo = "libfolia";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-D7iA40E0dkkLCqjLUcUd5UvoQJnIzdXAPdXPyeozrow=";
+    hash = "sha256-6GkySWGw5bJQkIRaYnrCch7ave3A8j2aY4GG79PwyrU=";
   };
 
   nativeBuildInputs = [
