From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bzflag: 2.4.30 -> 2.4.32
Date: Mon, 16 Nov 2026 06:45:59 +0000
Message-ID: <588914.patch.fd5c6d4583c8@nixpkgs.nixlore.dev>
In-Reply-To: <588914@nixpkgs.nixlore.dev>
References: <588914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588914/commits/fd5c6d4583c8fd9c8a791a0071ce78e7f828be2f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
