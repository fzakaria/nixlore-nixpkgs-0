From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] messer-slim: 5.2 -> 6.0
Date: Tue, 08 Dec 2026 14:19:02 +0000
Message-ID: <599345.patch.53d63643d967@nixpkgs.nixlore.dev>
In-Reply-To: <599345@nixpkgs.nixlore.dev>
References: <599345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599345/commits/53d63643d9676401d7d308b1dbee6556a8b3a917
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/me/messer-slim/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/me/messer-slim/package.nix b/pkgs/by-name/me/messer-slim/package.nix
index d3dbdca153ae..585822fb09f1 100644
--- a/pkgs/by-name/me/messer-slim/package.nix
+++ b/pkgs/by-name/me/messer-slim/package.nix
@@ -8,14 +8,14 @@
 }:
 
 stdenv.mkDerivation (finalAttrs: {
-  version = "5.2";
+  version = "6.0";
   pname = "messer-slim";
 
   src = fetchFromGitHub {
     owner = "MesserLab";
     repo = "SLiM";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-gZd++3puztnjFjnc0GlkpZWG2oZlzY4I+8fOW5G8vWY=";
+    hash = "sha256-zhdKk2SEaNkmLQ5m3ZsCnorcaAD+EEn1fXwuRjdAXYA=";
   };
 
   nativeBuildInputs = [
