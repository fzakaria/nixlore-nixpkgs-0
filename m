From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] warzone2100: 4.6.3 -> 4.7.0-beta1
Date: Sat, 04 Apr 2026 23:52:43 +0000
Message-ID: <506792.patch.e36b86883297@nixpkgs.nixlore.dev>
In-Reply-To: <506792@nixpkgs.nixlore.dev>
References: <506792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506792/commits/e36b8688329731e1d9fc54cd41ac94b9ffdda43c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wa/warzone2100/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/wa/warzone2100/package.nix b/pkgs/by-name/wa/warzone2100/package.nix
index d71e030ad15a..73b98568c4c6 100644
--- a/pkgs/by-name/wa/warzone2100/package.nix
+++ b/pkgs/by-name/wa/warzone2100/package.nix
@@ -50,11 +50,11 @@ in
 
 stdenv.mkDerivation (finalAttrs: {
   inherit pname;
-  version = "4.6.3";
+  version = "4.7.0-beta1";
 
   src = fetchurl {
     url = "mirror://sourceforge/project/warzone2100/releases/${finalAttrs.version}/warzone2100_src.tar.xz";
-    hash = "sha256-Qx/iQ2z/loeOLtTtxtBzlFOtYpPWQwtYMt6bUi/wsTo=";
+    hash = "sha256-d0++y1iq+QJ4ZxphAYdlmh2IecQCvTig5M6k/kXbuSM=";
   };
 
   buildInputs = [
