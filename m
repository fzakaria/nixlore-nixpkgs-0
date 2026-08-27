From: "sh0uv1" <mirantuten@yandex.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] feishin: bump electron to v43
Date: Thu, 27 Aug 2026 14:02:45 +0000
Message-ID: <557060.patch.59b160ed6488@nixpkgs.nixlore.dev>
In-Reply-To: <557060@nixpkgs.nixlore.dev>
References: <557060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557060/commits/59b160ed6488b62154200b230126c84fb07acc3a
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 4b374356a644aa37514417363e58f220af6dd8d2)
---
 pkgs/by-name/fe/feishin/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fe/feishin/package.nix b/pkgs/by-name/fe/feishin/package.nix
index 0ecd436e621c..bee3c1cd6da7 100644
--- a/pkgs/by-name/fe/feishin/package.nix
+++ b/pkgs/by-name/fe/feishin/package.nix
@@ -3,7 +3,7 @@
   stdenv,
   buildNpmPackage,
   fetchFromGitHub,
-  electron_41,
+  electron_43,
   mpv-unwrapped,
   fetchPnpmDeps,
   pnpmConfigHook,
@@ -27,7 +27,7 @@ let
     hash = "sha256-2UKJBUZNUpUUZIG1JFXok7YJdzqt+Ge0ykHUm8BeNcw=";
   };
 
-  electron = electron_41;
+  electron = electron_43;
 
   # Fix pnpm issue on darwin https://github.com/NixOS/nixpkgs/issues/525627
   pnpm = pnpm_11.override { nodejs-slim = nodejs-slim_latest; };
