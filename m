From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/52] dialect: remove explicit strictDeps
Date: Fri, 18 Sep 2026 16:32:18 +0000
Message-ID: <564645.patch.87f879229185@nixpkgs.nixlore.dev>
In-Reply-To: <564645@nixpkgs.nixlore.dev>
References: <564645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564645/commits/87f8792291850ab68e5de6f4ffdfd3f2b12d60bc
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/di/dialect/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/di/dialect/package.nix b/pkgs/by-name/di/dialect/package.nix
index e32993400268..0efa9746fe28 100644
--- a/pkgs/by-name/di/dialect/package.nix
+++ b/pkgs/by-name/di/dialect/package.nix
@@ -76,8 +76,6 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
 
   doCheck = false;
 
-  strictDeps = true;
-
   passthru.updateScript = nix-update-script { };
 
   meta = {
