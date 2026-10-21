From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cf: 1.0.0-beta.18 -> 1.0.0-beta.20
Date: Wed, 21 Oct 2026 00:58:55 +0000
Message-ID: <576618.patch.5896ab44c6e2@nixpkgs.nixlore.dev>
In-Reply-To: <576618@nixpkgs.nixlore.dev>
References: <576618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576618/commits/5896ab44c6e257be985f196c8cafb3065b67d9e1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cf/cf/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/cf/cf/package.nix b/pkgs/by-name/cf/cf/package.nix
index 9ea110a6fe7a..dbf96262951b 100644
--- a/pkgs/by-name/cf/cf/package.nix
+++ b/pkgs/by-name/cf/cf/package.nix
@@ -19,7 +19,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "cf";
-  version = "1.0.0-beta.18";
+  version = "1.0.0-beta.20";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -28,7 +28,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "cloudflare";
     repo = "cf";
     tag = "cf@${finalAttrs.version}";
-    hash = "sha256-3AjBiAO5mlEMMyzTrq5n3gnhyI7WL8vSTIHIo0bt9ig=";
+    hash = "sha256-t9hazxYXRBNjdQNDVYzUx91tewOWse9NG5IGnsewDJk=";
   };
 
   pnpmWorkspaces = [ "cf" ];
@@ -44,7 +44,7 @@ stdenv.mkDerivation (finalAttrs: {
     fetcherVersion = 4;
     # Avoid pnpm's macOS clone probe leaving v11/links in the dependency archive.
     pnpmInstallFlags = [ "--package-import-method=copy" ];
-    hash = "sha256-N7S2/X/5k1ae8c35K6If61V0cyFwj4TDmUkp+Ctdpes=";
+    hash = "sha256-MDn+N4xoe6gcYP+OkuwpBjunkAjIYstWE+jecFOgzPE=";
   };
 
   nativeBuildInputs = [
