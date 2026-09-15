From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stirling-pdf-desktop: fix mainProgram
Date: Tue, 15 Sep 2026 13:58:55 +0000
Message-ID: <563592.patch.1b9f2dd4007e@nixpkgs.nixlore.dev>
In-Reply-To: <563592@nixpkgs.nixlore.dev>
References: <563592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563592/commits/1b9f2dd4007ebc2df360179c1a110f09e09df1fc
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 5ccbf893ea90130c9a40ed938d3a44647e7e77c9)
---
 pkgs/by-name/st/stirling-pdf/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/st/stirling-pdf/package.nix b/pkgs/by-name/st/stirling-pdf/package.nix
index 7a2b928bc343..c2158a306237 100644
--- a/pkgs/by-name/st/stirling-pdf/package.nix
+++ b/pkgs/by-name/st/stirling-pdf/package.nix
@@ -184,7 +184,7 @@ stdenv.mkDerivation (finalAttrs: {
       + (if isDesktopVariant then "runnable as a desktop app" else "hostable as a web app");
     homepage = "https://github.com/Stirling-Tools/Stirling-PDF";
     license = lib.licenses.mit; # TODO: figure out what proper licensing should be
-    mainProgram = if isDesktopVariant then "stirling-pdf" else "Stirling-PDF";
+    mainProgram = "Stirling-PDF";
     maintainers = with lib.maintainers; [
       tomasajt
       staticdev
