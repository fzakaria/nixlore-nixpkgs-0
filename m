From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] survex: 1.4.22 -> 1.4.24
Date: Sat, 17 Oct 2026 01:01:42 +0000
Message-ID: <575057.patch.7443530e447c@nixpkgs.nixlore.dev>
In-Reply-To: <575057@nixpkgs.nixlore.dev>
References: <575057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575057/commits/7443530e447c2801bc9c9eb240a4bea93da9d1aa
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/su/survex/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/su/survex/package.nix b/pkgs/by-name/su/survex/package.nix
index 07ea3ca3d66a..a3dace103742 100644
--- a/pkgs/by-name/su/survex/package.nix
+++ b/pkgs/by-name/su/survex/package.nix
@@ -19,11 +19,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "survex";
-  version = "1.4.22";
+  version = "1.4.24";
 
   src = fetchurl {
     url = "https://survex.com/software/${finalAttrs.version}/survex-${finalAttrs.version}.tar.gz";
-    hash = "sha256-omli2IhiHP0gQ6fMaiJ/yQUTDfvRTEUNwcTAL7/dnbw=";
+    hash = "sha256-eknJgHmIJmjYAq8lAPAl50406h4xhcrDQhmnIhX1ta0=";
   };
 
   nativeBuildInputs = [
