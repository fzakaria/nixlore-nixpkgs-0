From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libsecret: 0.21.7 -> 0.21.8.2
Date: Mon, 28 Sep 2026 09:48:32 +0000
Message-ID: <567817.patch.a7abfe70afef@nixpkgs.nixlore.dev>
In-Reply-To: <567817@nixpkgs.nixlore.dev>
References: <567817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567817/commits/a7abfe70afefea9aab815d78c09745337fc8136b
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.gnome.org/GNOME/libsecret/-/compare/0.21.7...0.21.8.2

Not-cherry-picked-because: GNOME 50.5 will only reach stable
---
 pkgs/by-name/li/libsecret/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libsecret/package.nix b/pkgs/by-name/li/libsecret/package.nix
index 92ab2fa2f8c1..ebaba034861d 100644
--- a/pkgs/by-name/li/libsecret/package.nix
+++ b/pkgs/by-name/li/libsecret/package.nix
@@ -71,7 +71,7 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "libsecret";
-  version = "0.21.7";
+  version = "0.21.8.2";
 
   outputs = [
     "out"
@@ -81,7 +81,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   src = fetchurl {
     url = "mirror://gnome/sources/libsecret/${lib.versions.majorMinor finalAttrs.version}/libsecret-${finalAttrs.version}.tar.xz";
-    hash = "sha256-a0UuR1BZCitWF63EACbyjS9JA94V8SUOHRxAv9aO1V4=";
+    hash = "sha256-FClIM5xblx2PaoxwmVIfb9MZtv5z0mlLTm0zEO0otuY=";
   };
 
   depsBuildBuild = [
