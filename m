From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] faust-physicalmodeling: 2.85.5 -> 2.85.9
Date: Sat, 15 Aug 2026 09:47:22 +0000
Message-ID: <552931.patch.67f58528c009@nixpkgs.nixlore.dev>
In-Reply-To: <552931@nixpkgs.nixlore.dev>
References: <552931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552931/commits/67f58528c00943756f9d4d31fb26b18070489459
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fa/faust-physicalmodeling/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fa/faust-physicalmodeling/package.nix b/pkgs/by-name/fa/faust-physicalmodeling/package.nix
index 4cb9580e18a4..36c3a79e16a5 100644
--- a/pkgs/by-name/fa/faust-physicalmodeling/package.nix
+++ b/pkgs/by-name/fa/faust-physicalmodeling/package.nix
@@ -8,13 +8,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "faust-physicalmodeling";
-  version = "2.85.5";
+  version = "2.85.9";
 
   src = fetchFromGitHub {
     owner = "grame-cncm";
     repo = "faust";
     rev = finalAttrs.version;
-    sha256 = "sha256-bp9awzdzhOjI+kFwcKX85Da1CojSSIAZ7vYEL5ZT034=";
+    sha256 = "sha256-dK7UPoPpbiQNQCrcaJc/U3U3eOoIUcHK/WQeTDg4vqE=";
   };
 
   nativeBuildInputs = [
