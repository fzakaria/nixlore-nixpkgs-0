From: "Ryan Omasta" <git@ryand.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cryptsetup: 2.8.8 -> 2.8.9
Date: Mon, 23 Nov 2026 22:35:01 +0000
Message-ID: <592306.patch.382faccde66e@nixpkgs.nixlore.dev>
In-Reply-To: <592306@nixpkgs.nixlore.dev>
References: <592306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592306/commits/382faccde66e42b8ccbf0ed21281699e43c929eb
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://gitlab.com/cryptsetup/cryptsetup/-/compare/v2.8.8...v2.8.9

Signed-off-by: Ryan Omasta <git@ryand.ca>
---
 pkgs/by-name/cr/cryptsetup/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/cr/cryptsetup/package.nix b/pkgs/by-name/cr/cryptsetup/package.nix
index 3cb9df938375..2fbaf40bf543 100644
--- a/pkgs/by-name/cr/cryptsetup/package.nix
+++ b/pkgs/by-name/cr/cryptsetup/package.nix
@@ -25,7 +25,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "cryptsetup";
-  version = "2.8.8";
+  version = "2.8.9";
 
   outputs = [
     "bin"
@@ -39,7 +39,7 @@ stdenv.mkDerivation (finalAttrs: {
     url =
       "mirror://kernel/linux/utils/cryptsetup/v${lib.versions.majorMinor finalAttrs.version}/"
       + "cryptsetup-${finalAttrs.version}.tar.xz";
-    hash = "sha256-Os+mhfLdf8yDLgt3vHCTqn2lVKUc6Nr7tBOOqoVO7jU=";
+    hash = "sha256-hmcIWk9ZF0kolItQG0oqaPfxzOHP5GFwuPQPplNHQrM=";
   };
 
   patches = [
