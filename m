From: "winston" <hey@winston.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] evince: 48.1 -> 48.4
Date: Fri, 22 May 2026 01:13:20 +0000
Message-ID: <522872.patch.837e9d613030@nixpkgs.nixlore.dev>
In-Reply-To: <522872@nixpkgs.nixlore.dev>
References: <522872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522872/commits/837e9d61303079f52c21e3da2ffebbc5cdf8c91e
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Security update for CVE-2026-46529
See https://gitlab.gnome.org/GNOME/evince/-/work_items/2153

(cherry picked from commit 436577778a7e429aa7af4f6809fa65867616bf34)
---
 pkgs/by-name/ev/evince/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ev/evince/package.nix b/pkgs/by-name/ev/evince/package.nix
index 2e46dce4a9c9..c8d68aea602b 100644
--- a/pkgs/by-name/ev/evince/package.nix
+++ b/pkgs/by-name/ev/evince/package.nix
@@ -42,7 +42,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "evince";
-  version = "48.1";
+  version = "48.4";
 
   outputs = [
     "out"
@@ -52,7 +52,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   src = fetchurl {
     url = "mirror://gnome/sources/evince/${lib.versions.major finalAttrs.version}/evince-${finalAttrs.version}.tar.xz";
-    hash = "sha256-fYuab6OgXT9bkEiFkCdojHOniP9ukjvDlFEmiElD+hA=";
+    hash = "sha256-8pbFxmKIZjXUzVl+isCvzeeYK+RIZTPCt/CVsmi+hmg=";
   };
 
   depsBuildBuild = [
