From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] e16: 1.0.31 -> 1.0.32
Date: Tue, 08 Sep 2026 01:49:52 +0000
Message-ID: <561123.patch.3b8b1e0a2e23@nixpkgs.nixlore.dev>
In-Reply-To: <561123@nixpkgs.nixlore.dev>
References: <561123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561123/commits/3b8b1e0a2e237ba388b93de2fef81ec8055ae8d5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/e1/e16/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/e1/e16/package.nix b/pkgs/by-name/e1/e16/package.nix
index de0b127bc0aa..7d3c6ed743b6 100644
--- a/pkgs/by-name/e1/e16/package.nix
+++ b/pkgs/by-name/e1/e16/package.nix
@@ -23,11 +23,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "e16";
-  version = "1.0.31";
+  version = "1.0.32";
 
   src = fetchurl {
     url = "mirror://sourceforge/enlightenment/e16-${finalAttrs.version}.tar.xz";
-    hash = "sha256-ZQTsIy/BiO/xUiCu+bc2n406F0unAinxyYLjVRfUSiQ=";
+    hash = "sha256-BrbvWToTBRcNnLcHFOoVsFSoSon01QfCpdTXTaJj3g0=";
   };
 
   nativeBuildInputs = [
