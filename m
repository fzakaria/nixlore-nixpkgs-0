From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixVersions.git: 2.36pre20261112_eb1c3481 -> 2.37pre20261119_3705f35d
Date: Thu, 19 Nov 2026 22:45:28 +0000
Message-ID: <590643.patch.c5bfe184ee63@nixpkgs.nixlore.dev>
In-Reply-To: <590643@nixpkgs.nixlore.dev>
References: <590643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590643/commits/c5bfe184ee6346ee7b56179ae344bff8b0323074
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/package-management/nix/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/package-management/nix/default.nix b/pkgs/tools/package-management/nix/default.nix
index e55d7dacd633..e9c8b93f1107 100644
--- a/pkgs/tools/package-management/nix/default.nix
+++ b/pkgs/tools/package-management/nix/default.nix
@@ -226,12 +226,12 @@ lib.makeExtensible (
           src = fetchFromGitHub {
             owner = "NixOS";
             repo = "nix";
-            rev = "eb1c34815a4699baba92ffdc7cfbfd82196ca56e";
-            hash = "sha256-nWOxmBRHfjNO71DTno+Jky5V5pMBQT9TIgyjcp1rBaw=";
+            rev = "3705f35ddcdca8d777c1d75b939eb6a3a4ac9ebb";
+            hash = "sha256-iAMmddn8BngOfPG7sc59wDJDsmUL1cKEL43mU1rDHY4=";
           };
         in
         (nixDependencies.callPackage ./modular/packages.nix {
-          version = "2.36pre20261112_${lib.substring 0 8 src.rev}";
+          version = "2.37pre20261119_${lib.substring 0 8 src.rev}";
           inherit teams;
           otherSplices = generateSplicesForNixComponents "nixComponents_git";
           src = removeFunctionalTests commonDisabledTests src;
