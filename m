From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] free42: 3.3.12 -> 3.4.1
Date: Wed, 28 Oct 2026 15:13:28 +0000
Message-ID: <580091.patch.ae5e4ba83df1@nixpkgs.nixlore.dev>
In-Reply-To: <580091@nixpkgs.nixlore.dev>
References: <580091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580091/commits/ae5e4ba83df10186699307b35ec6b6d81b7a9728
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fr/free42/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fr/free42/package.nix b/pkgs/by-name/fr/free42/package.nix
index fbeaddd1bb77..16efc87dcac1 100644
--- a/pkgs/by-name/fr/free42/package.nix
+++ b/pkgs/by-name/fr/free42/package.nix
@@ -11,11 +11,11 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "free42";
-  version = "3.3.12";
+  version = "3.4.1";
 
   src = fetchurl {
     url = "https://thomasokken.com/free42/upstream/free42-nologo-${finalAttrs.version}.tgz";
-    hash = "sha256-Ybr5IwqYBIXGWcLBM2drKuN2NDBta299X/3hvzvGPeU=";
+    hash = "sha256-6ZAnqlJUGL9PW/Ng1eM3Y5LFxRmoSp+BWxXcagiFhvg=";
   };
 
   nativeBuildInputs = [
