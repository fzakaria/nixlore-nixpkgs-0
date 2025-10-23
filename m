From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 002/100] jansson: 2.14 -> 2.14.1
Date: Thu, 23 Oct 2025 12:12:09 +0000
Message-ID: <454871.patch.d9c43bc3545a@nixpkgs.nixlore.dev>
In-Reply-To: <454871@nixpkgs.nixlore.dev>
References: <454871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454871/commits/d9c43bc3545a82d52b08e6b2cc1518dfe8d0858a
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/akheron/jansson/compare/v2.14...v2.14.1

Changelog: https://github.com/akheron/jansson/raw/v2.14.1/CHANGES
(cherry picked from commit fb56a4336fb04388a245e89a21c801823ee4c585)
---
 pkgs/by-name/ja/jansson/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ja/jansson/package.nix b/pkgs/by-name/ja/jansson/package.nix
index bb0035b97669..12978a7c5996 100644
--- a/pkgs/by-name/ja/jansson/package.nix
+++ b/pkgs/by-name/ja/jansson/package.nix
@@ -10,7 +10,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "jansson";
-  version = "2.14";
+  version = "2.14.1";
 
   outputs = [
     "dev"
@@ -21,7 +21,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "akheron";
     repo = "jansson";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-FQgy2+g3AyRVJeniqPQj0KNeHgPdza2pmEIXqSyYry4=";
+    hash = "sha256-ct/EzRDrHkZrCcm98XGCbjbOM2h3AAMldPoTWA5+dAE=";
   };
 
   nativeBuildInputs = [
