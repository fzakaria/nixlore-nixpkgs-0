From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libsecret: 0.21.7 -> 0.21.8.2
Date: Thu, 17 Sep 2026 14:46:49 +0000
Message-ID: <564244.patch.01f64627be99@nixpkgs.nixlore.dev>
In-Reply-To: <564244@nixpkgs.nixlore.dev>
References: <564244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564244/commits/01f64627be99440bca9d17f4781cfe4bd124ee0b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
