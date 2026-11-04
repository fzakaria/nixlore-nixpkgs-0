From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] htpdate: 2.0.2 -> 2.1.0
Date: Wed, 04 Nov 2026 18:10:16 +0000
Message-ID: <583266.patch.ab0b414cc64a@nixpkgs.nixlore.dev>
In-Reply-To: <583266@nixpkgs.nixlore.dev>
References: <583266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583266/commits/ab0b414cc64a5e63a7b8fefed64080213dce3cbb
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ht/htpdate/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ht/htpdate/package.nix b/pkgs/by-name/ht/htpdate/package.nix
index c92446ffe32a..39b61debed11 100644
--- a/pkgs/by-name/ht/htpdate/package.nix
+++ b/pkgs/by-name/ht/htpdate/package.nix
@@ -5,14 +5,14 @@
 }:
 
 stdenv.mkDerivation (finalAttrs: {
-  version = "2.0.2";
+  version = "2.1.0";
   pname = "htpdate";
 
   src = fetchFromGitHub {
     owner = "twekkel";
     repo = "htpdate";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-aDir0e/itYxo0wgKIyT2chEVyXgz6nd2JOuyo7Yq/js=";
+    sha256 = "sha256-1ycCfWJBZqET1bWKv/ieCAWqD59Hm4hGLuPOgLkD8do=";
   };
 
   makeFlags = [
