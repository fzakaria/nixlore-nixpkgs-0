From: =?utf-8?q?Kam__=E2=98=84=EF=B8=8F?= <hello@sourcey.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] icey: update project links
Date: Mon, 30 Mar 2026 02:27:24 +0000
Message-ID: <504863.patch.5b31cb190b60@nixpkgs.nixlore.dev>
In-Reply-To: <504863@nixpkgs.nixlore.dev>
References: <504863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504863/commits/5b31cb190b60c0d67fe011d36ee93919db9c7c12
X-GitHub-Login: auscaster
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ic/icey/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ic/icey/package.nix b/pkgs/by-name/ic/icey/package.nix
index fc402fa00239..2fc62beb7342 100644
--- a/pkgs/by-name/ic/icey/package.nix
+++ b/pkgs/by-name/ic/icey/package.nix
@@ -19,7 +19,7 @@ stdenv.mkDerivation (finalAttrs: {
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
-    owner = "nilstate";
+    owner = "auscaster";
     repo = "icey";
     tag = finalAttrs.version;
     hash = "sha256-vgbKU3z719WXxQcPorF3ts706GhGhmKdGi2MueUW8Og=";
@@ -67,7 +67,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   meta = {
     description = "C++20 real-time media stack and libwebrtc alternative";
-    homepage = "https://0state.com/icey/";
+    homepage = "https://auscaster.com/icey/";
     license = lib.licenses.lgpl21Plus;
     maintainers = with lib.maintainers; [ auscaster ];
     platforms = lib.platforms.linux;
