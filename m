From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libsecret: 0.21.7 -> 0.21.8.2
Date: Sun, 27 Sep 2026 22:20:40 +0000
Message-ID: <567674.patch.ebbef9a5e85c@nixpkgs.nixlore.dev>
In-Reply-To: <567674@nixpkgs.nixlore.dev>
References: <567674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567674/commits/ebbef9a5e85c434eb9ea5ea2f29a113fb8e7d50d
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
