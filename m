From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] level-zero: 1.26.1 -> 1.26.2
Date: Wed, 17 Dec 2025 20:56:49 +0000
Message-ID: <471807.patch.055eb2f5dac9@nixpkgs.nixlore.dev>
In-Reply-To: <471807@nixpkgs.nixlore.dev>
References: <471807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471807/commits/055eb2f5dac9e3e4b6ae2892f92e1ba57741d462
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/oneapi-src/level-zero/compare/v1.26.1...v1.26.2

Changelog: https://github.com/oneapi-src/level-zero/blob/v1.26.2/CHANGELOG.md
---
 pkgs/by-name/le/level-zero/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/le/level-zero/package.nix b/pkgs/by-name/le/level-zero/package.nix
index 76ea9cb1466e..670c0fc3f963 100644
--- a/pkgs/by-name/le/level-zero/package.nix
+++ b/pkgs/by-name/le/level-zero/package.nix
@@ -11,13 +11,13 @@
 
 stdenv.mkDerivation rec {
   pname = "level-zero";
-  version = "1.26.1";
+  version = "1.26.2";
 
   src = fetchFromGitHub {
     owner = "oneapi-src";
     repo = "level-zero";
     tag = "v${version}";
-    hash = "sha256-wLxMt55h+j4wzsRWXWI1NP8oi0WpsTLGGIEKADZqOfQ=";
+    hash = "sha256-I1/zhAnfgHF1jN7EhHFWshkk8lZE0rjYQxPwzgq0aF0=";
   };
 
   nativeBuildInputs = [
