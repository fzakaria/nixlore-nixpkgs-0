From: "Hythera" <87016780+Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] libcerf: 3.6 -> 3.8
Date: Sat, 12 Sep 2026 13:37:15 +0000
Message-ID: <562594.patch.712fb30059b5@nixpkgs.nixlore.dev>
In-Reply-To: <562594@nixpkgs.nixlore.dev>
References: <562594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562594/commits/712fb30059b5b29b2a94c7ba3c2664da19798e18
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

changelog: https://jugit.fz-juelich.de/mlz/lib/cerf/-/blob/v3.8/CHANGELOG

diff: https://jugit.fz-juelich.de/mlz/lib/cerf/-/compare/v3.6...v3.8
---
 pkgs/by-name/li/libcerf/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libcerf/package.nix b/pkgs/by-name/li/libcerf/package.nix
index ca4f44d7bfee..594e4ff695fb 100644
--- a/pkgs/by-name/li/libcerf/package.nix
+++ b/pkgs/by-name/li/libcerf/package.nix
@@ -10,7 +10,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libcerf";
-  version = "3.6";
+  version = "3.8";
 
   src = fetchFromGitLab {
     domain = "jugit.fz-juelich.de";
@@ -18,7 +18,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "lib";
     repo = "cerf";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-JLkZmKaB1TMM2nVg640QLY7xmUQU/Fl4MOSM+OLlMLs=";
+    hash = "sha256-G0a79i9EqUSoVq2ngdNqqCodTh3AG4apR3t8lqRP4lk=";
   };
 
   nativeBuildInputs = [
