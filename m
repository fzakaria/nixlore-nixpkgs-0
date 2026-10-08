From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 087/100] so: remove redundant strictDeps
Date: Thu, 08 Oct 2026 13:38:16 +0000
Message-ID: <571730.patch.fcb73195365b@nixpkgs.nixlore.dev>
In-Reply-To: <571730@nixpkgs.nixlore.dev>
References: <571730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571730/commits/fcb73195365b2c7fae1b4fb7e2902e876454d7d8
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/so/so/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/so/so/package.nix b/pkgs/by-name/so/so/package.nix
index 7b7b5cda708f..be47a7678ca0 100644
--- a/pkgs/by-name/so/so/package.nix
+++ b/pkgs/by-name/so/so/package.nix
@@ -34,8 +34,6 @@ let
       libiconv
     ];
 
-    strictDeps = true;
-
     passthru = {
       tests = {
         version = testers.testVersion {
