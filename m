From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] box2d_2: 2.4.2 -> 3.2.0
Date: Mon, 19 Oct 2026 07:28:21 +0000
Message-ID: <575868.patch.92db481bc1db@nixpkgs.nixlore.dev>
In-Reply-To: <575868@nixpkgs.nixlore.dev>
References: <575868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575868/commits/92db481bc1dbb3508ef873b61c58dbde2ef8e321
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/erincatto/box2d/compare/v2.4.2...v3.2.0

Changelog: https://github.com/erincatto/box2d/releases/tag/v3.2.0
---
 pkgs/by-name/bo/box2d_2/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/bo/box2d_2/package.nix b/pkgs/by-name/bo/box2d_2/package.nix
index 59b0d1d50408..1d012662c9b3 100644
--- a/pkgs/by-name/bo/box2d_2/package.nix
+++ b/pkgs/by-name/bo/box2d_2/package.nix
@@ -27,13 +27,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "box2d";
-  version = "2.4.2";
+  version = "3.2.0";
 
   src = fetchFromGitHub {
     owner = "erincatto";
     repo = "box2d";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-yvhpgiZpjTPeSY7Ma1bh4LwIokUUKB10v2WHlamL9D8=";
+    hash = "sha256-q+7YbDq+BUQklfduc7+Nfgy6XeAWouehfm8Ct7e++os=";
   };
 
   nativeBuildInputs = [
