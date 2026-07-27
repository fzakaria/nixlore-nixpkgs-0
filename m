From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] six-sines: 1.2.0 -> 1.2.1
Date: Mon, 27 Jul 2026 23:36:39 +0000
Message-ID: <546486.patch.38e7c026c51a@nixpkgs.nixlore.dev>
In-Reply-To: <546486@nixpkgs.nixlore.dev>
References: <546486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546486/commits/38e7c026c51af92942918396d6cdfcdcefeb0b72
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/si/six-sines/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/si/six-sines/package.nix b/pkgs/by-name/si/six-sines/package.nix
index 1f03f2f282ce..ed23b804fc0e 100644
--- a/pkgs/by-name/si/six-sines/package.nix
+++ b/pkgs/by-name/si/six-sines/package.nix
@@ -32,7 +32,7 @@ let
   # `base_sdks.cmake` short-circuits the CPM path when *_SDK_ROOT is set.
   #
   # Revisions are pinned to whatever the clap-wrapper submodule at the
-  # six-sines v1.2.0 tag requests in cmake/base_sdks.cmake. When bumping
+  # six-sines v1.2.1 tag requests in cmake/base_sdks.cmake. When bumping
   # six-sines, re-check those tags here.
   vst3sdk = fetchFromGitHub {
     owner = "steinbergmedia";
@@ -67,7 +67,7 @@ in
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "six-sines";
-  version = "1.2.0";
+  version = "1.2.1";
   __structuredAttrs = true;
   strictDeps = true;
 
@@ -76,7 +76,7 @@ stdenv.mkDerivation (finalAttrs: {
     repo = "six-sines";
     rev = "v${finalAttrs.version}";
     fetchSubmodules = true;
-    hash = "sha256-6m3+IthBnBvRX8gB8JH3NVN7ot3jTn5zSl/HYUB5Zy4=";
+    hash = "sha256-Sq94n5pG6JOOeLAtk13RUGqk0T6XxhT0hXPw18r3Lqs=";
   };
 
   nativeBuildInputs = [
