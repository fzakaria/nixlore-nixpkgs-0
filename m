From: "Bad3r" <25513724+Bad3r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] dwarfs: 0.12.4 -> 0.14.0
Date: Sat, 28 Feb 2026 16:03:30 +0000
Message-ID: <495245.patch.b53377300ee3@nixpkgs.nixlore.dev>
In-Reply-To: <495245@nixpkgs.nixlore.dev>
References: <495245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495245/commits/b53377300ee3b4a3aee482fb740722c7a1170a99
X-GitHub-Login: Bad3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/mhx/dwarfs/releases/tag/v0.14.0
---
 pkgs/by-name/dw/dwarfs/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/dw/dwarfs/package.nix b/pkgs/by-name/dw/dwarfs/package.nix
index c0d7424775f1..18fd1fca30f4 100644
--- a/pkgs/by-name/dw/dwarfs/package.nix
+++ b/pkgs/by-name/dw/dwarfs/package.nix
@@ -34,14 +34,14 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "dwarfs";
-  version = "0.12.4";
+  version = "0.14.0";
 
   src = fetchFromGitHub {
     owner = "mhx";
     repo = "dwarfs";
     tag = "v${finalAttrs.version}";
     fetchSubmodules = true;
-    hash = "sha256-EYNnmv0QKdWddIRFRsuwsazHep3nrJ8lInlR4S67rME=";
+    hash = "sha256-4Ec1AqumTSPZpPEi528OaO3bOU1Soc8ZHuuKXIDvCUA=";
   };
 
   cmakeFlags = [
