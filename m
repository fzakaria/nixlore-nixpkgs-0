From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zxcvbn-c: 2.6 -> 2.7
Date: Sun, 04 Oct 2026 03:29:14 +0000
Message-ID: <570034.patch.2dddffa589db@nixpkgs.nixlore.dev>
In-Reply-To: <570034@nixpkgs.nixlore.dev>
References: <570034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570034/commits/2dddffa589dbc1e2cd81f5acc9214c5b7bdd38f9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/zx/zxcvbn-c/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/zx/zxcvbn-c/package.nix b/pkgs/by-name/zx/zxcvbn-c/package.nix
index d3c5c8d756d3..0647d770432e 100644
--- a/pkgs/by-name/zx/zxcvbn-c/package.nix
+++ b/pkgs/by-name/zx/zxcvbn-c/package.nix
@@ -5,13 +5,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "zxcvbn-c";
-  version = "2.6";
+  version = "2.7";
 
   src = fetchFromGitHub {
     owner = "tsyrogit";
     repo = "zxcvbn-c";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-/ATlpcx0XTtmzs6REA2YsnINKWz5xPNaetfhfyMuFP0=";
+    sha256 = "sha256-xvdoH+r3kcFpsgJ0po/S5Q6m6yxVitxp+DP+kLS5YRI=";
   };
 
   installPhase = ''
