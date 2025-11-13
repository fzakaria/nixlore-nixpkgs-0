From: "Daste" <stefankar1000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] feishin: Bump electron from 36 to 38
Date: Thu, 13 Nov 2025 11:58:48 +0000
Message-ID: <461218.patch.b0e7468b33b2@nixpkgs.nixlore.dev>
In-Reply-To: <461218@nixpkgs.nixlore.dev>
References: <461218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461218/commits/b0e7468b33b2f2c1657c9a9db556481e3cbffc8b
X-GitHub-Login: Daste745
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Feishin will be using electron 38 in version 0.21.3, which is
currently in beta.

While we're still on 0.21.2, bumping electron doesn't break the app and
it still works as expected.

Also resolves a warning about Electron versions below 37.0.0 being EOL.
---
 pkgs/by-name/fe/feishin/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fe/feishin/package.nix b/pkgs/by-name/fe/feishin/package.nix
index 681819df852d..e73785edd2d5 100644
--- a/pkgs/by-name/fe/feishin/package.nix
+++ b/pkgs/by-name/fe/feishin/package.nix
@@ -3,7 +3,7 @@
   stdenv,
   buildNpmPackage,
   fetchFromGitHub,
-  electron_36,
+  electron_38,
   dart-sass,
   pnpm_10,
   darwin,
@@ -21,7 +21,7 @@ let
     hash = "sha256-F5m0hsN1BLfiUcl2Go54bpFnN8ktn6Rqa/df1xxoCA4=";
   };
 
-  electron = electron_36;
+  electron = electron_38;
   pnpm = pnpm_10;
 in
 buildNpmPackage {
