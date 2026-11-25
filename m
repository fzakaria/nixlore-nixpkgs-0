From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 018/100] bzflag: 2.4.30 -> 2.4.32
Date: Wed, 25 Nov 2026 10:07:19 +0000
Message-ID: <592968.patch.6f6d790acf2c@nixpkgs.nixlore.dev>
In-Reply-To: <592968@nixpkgs.nixlore.dev>
References: <592968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592968/commits/6f6d790acf2ce4ae450edcf50f9b3a0305a9b917
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit fd5c6d4583c8fd9c8a791a0071ce78e7f828be2f)
---
 pkgs/by-name/bz/bzflag/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/bz/bzflag/package.nix b/pkgs/by-name/bz/bzflag/package.nix
index ae167ba45cd2..179e8a470c68 100644
--- a/pkgs/by-name/bz/bzflag/package.nix
+++ b/pkgs/by-name/bz/bzflag/package.nix
@@ -15,13 +15,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "bzflag";
-  version = "2.4.30";
+  version = "2.4.32";
 
   src = fetchFromGitHub {
     owner = "BZFlag-Dev";
     repo = "bzflag";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-6lW3w1n1ZFs+Iw2wd0aJJpSSnymzkNmVLAgreW4l/6k=";
+    hash = "sha256-gy9nRAMk+XGEnCVzweUB8JPzgRyBWflPSAoNAcwrV5k=";
   };
 
   nativeBuildInputs = [
