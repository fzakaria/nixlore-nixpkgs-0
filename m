From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] faust-physicalmodeling: 2.83.1 -> 2.85.5
Date: Sun, 29 Mar 2026 21:02:39 +0000
Message-ID: <504809.patch.b9b406dcfc27@nixpkgs.nixlore.dev>
In-Reply-To: <504809@nixpkgs.nixlore.dev>
References: <504809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504809/commits/b9b406dcfc2701c821a33bbc85c0c670ba4f50d5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fa/faust-physicalmodeling/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fa/faust-physicalmodeling/package.nix b/pkgs/by-name/fa/faust-physicalmodeling/package.nix
index 80ffaa453b86..4cb9580e18a4 100644
--- a/pkgs/by-name/fa/faust-physicalmodeling/package.nix
+++ b/pkgs/by-name/fa/faust-physicalmodeling/package.nix
@@ -8,13 +8,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "faust-physicalmodeling";
-  version = "2.83.1";
+  version = "2.85.5";
 
   src = fetchFromGitHub {
     owner = "grame-cncm";
     repo = "faust";
     rev = finalAttrs.version;
-    sha256 = "sha256-c1I5ha9QvnC7jKdycAhW/iAzUcEA7NopXAquIS001Y8=";
+    sha256 = "sha256-bp9awzdzhOjI+kFwcKX85Da1CojSSIAZ7vYEL5ZT034=";
   };
 
   nativeBuildInputs = [
