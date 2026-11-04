From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] paperless-ngx: 3.3.4 -> 3.4.2
Date: Wed, 04 Nov 2026 16:48:55 +0000
Message-ID: <583231.patch.b9ad5ca7ca83@nixpkgs.nixlore.dev>
In-Reply-To: <583231@nixpkgs.nixlore.dev>
References: <583231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583231/commits/b9ad5ca7ca832ffa1a9e5085c86b069381ff5656
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/paperless-ngx/paperless-ngx/releases/tag/v3.4.2
---
 pkgs/by-name/pa/paperless-ngx/frontend.nix | 2 +-
 pkgs/by-name/pa/paperless-ngx/package.nix  | 4 ++--
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pa/paperless-ngx/frontend.nix b/pkgs/by-name/pa/paperless-ngx/frontend.nix
index 765e7e6436b0..bff9bcf6c89c 100644
--- a/pkgs/by-name/pa/paperless-ngx/frontend.nix
+++ b/pkgs/by-name/pa/paperless-ngx/frontend.nix
@@ -28,7 +28,7 @@ stdenv.mkDerivation (finalAttrs: {
     inherit pnpm;
     inherit (finalAttrs) pname version src;
     fetcherVersion = 4;
-    hash = "sha256-rUmXx0AbhSXZGIH5uMoidShhT1OjV6pThDvP6spmHYQ=";
+    hash = "sha256-E+LGBtLTJ8LllIalNtZta7dSWhqBTIU1Pm/jLQpfSJw=";
   };
 
   nativeBuildInputs = [
diff --git a/pkgs/by-name/pa/paperless-ngx/package.nix b/pkgs/by-name/pa/paperless-ngx/package.nix
index d3d0c12c0007..4a679c039015 100644
--- a/pkgs/by-name/pa/paperless-ngx/package.nix
+++ b/pkgs/by-name/pa/paperless-ngx/package.nix
@@ -59,14 +59,14 @@ let
 in
 pythonPackages.buildPythonApplication (finalAttrs: {
   pname = "paperless-ngx";
-  version = "3.3.4";
+  version = "3.4.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "paperless-ngx";
     repo = "paperless-ngx";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-KUDQ75CJc30Cjyx1UpKKzcN2erYv7gQ/q2H2wI4I6aY=";
+    hash = "sha256-ODKumKcCaV2aljZhgdAQcWqw8qoG8uqaaP55gQ6Dfzw=";
   };
 
   postPatch = ''
