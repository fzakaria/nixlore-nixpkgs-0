From: "Daste" <stefankar1000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] feishin: Bump electron from 36 to 38
Date: Mon, 24 Nov 2025 10:39:32 +0000
Message-ID: <464527.patch.d17665c1afbd@nixpkgs.nixlore.dev>
In-Reply-To: <464527@nixpkgs.nixlore.dev>
References: <464527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464527/commits/d17665c1afbd25cb1238c02f1ed43f8a9246c8ac
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Feishin will be using electron 38 in version 0.21.3, which is
currently in beta.

While we're still on 0.21.2, bumping electron doesn't break the app and
it still works as expected.

Also resolves a warning about Electron versions below 37.0.0 being EOL.

(cherry picked from commit b0e7468b33b2f2c1657c9a9db556481e3cbffc8b)
---
 pkgs/by-name/fe/feishin/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fe/feishin/package.nix b/pkgs/by-name/fe/feishin/package.nix
index 92290819e4c4..be5f74d17cc8 100644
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
@@ -22,7 +22,7 @@ let
     hash = "sha256-F5m0hsN1BLfiUcl2Go54bpFnN8ktn6Rqa/df1xxoCA4=";
   };
 
-  electron = electron_36;
+  electron = electron_38;
   pnpm = pnpm_10;
 in
 buildNpmPackage {
