From: "Hythera" <87016780+Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] libcerf: follow repo redirect
Date: Sat, 12 Sep 2026 13:37:12 +0000
Message-ID: <562594.patch.05e151c63265@nixpkgs.nixlore.dev>
In-Reply-To: <562594@nixpkgs.nixlore.dev>
References: <562594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562594/commits/05e151c63265f5d12c2b7bec7b5100ed1036ec1f
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libcerf/package.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libcerf/package.nix b/pkgs/by-name/li/libcerf/package.nix
index 1b73b6c19294..e8fa460e36f3 100644
--- a/pkgs/by-name/li/libcerf/package.nix
+++ b/pkgs/by-name/li/libcerf/package.nix
@@ -14,8 +14,9 @@ stdenv.mkDerivation (finalAttrs: {
 
   src = fetchFromGitLab {
     domain = "jugit.fz-juelich.de";
-    owner = "mlz";
-    repo = "libcerf";
+    group = "mlz";
+    owner = "lib";
+    repo = "cerf";
     tag = "v${finalAttrs.version}";
     hash = "sha256-JLkZmKaB1TMM2nVg640QLY7xmUQU/Fl4MOSM+OLlMLs=";
   };
@@ -34,7 +35,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   meta = {
     description = "Complex error (erf), Dawson, Faddeeva, and Voigt function library";
-    homepage = "https://jugit.fz-juelich.de/mlz/libcerf";
+    homepage = "https://jugit.fz-juelich.de/mlz/lib/cerf";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ hythera ];
     platforms = lib.platforms.all;
