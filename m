From: "isabel" <isabel@isabelroses.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] moonlight: 2026.3.1 -> 2026.3.2
Date: Wed, 18 Mar 2026 12:39:56 +0000
Message-ID: <501007.patch.8cf9b6f44f80@nixpkgs.nixlore.dev>
In-Reply-To: <501007@nixpkgs.nixlore.dev>
References: <501007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501007/commits/8cf9b6f44f801f5cde5f5079e2a4000ba1a7e6e1
X-GitHub-Login: isabelroses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/moonlight-mod/moonlight/compare/v2026.3.1...v2026.3.2

Changelog: https://raw.githubusercontent.com/moonlight-mod/moonlight/refs/tags/v2026.3.2/CHANGELOG.md
---
 pkgs/by-name/mo/moonlight/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mo/moonlight/package.nix b/pkgs/by-name/mo/moonlight/package.nix
index 83162746b2ed..55bc9ef69711 100644
--- a/pkgs/by-name/mo/moonlight/package.nix
+++ b/pkgs/by-name/mo/moonlight/package.nix
@@ -14,13 +14,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "moonlight";
-  version = "2026.3.1";
+  version = "2026.3.2";
 
   src = fetchFromGitHub {
     owner = "moonlight-mod";
     repo = "moonlight";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-v4GAFP5cN9UXzqG+JVGlqnTQBKyXB2/cUXiOvleuFDE=";
+    hash = "sha256-VcYHwjm5RUfvkABts5ZP+qqqxBHyiF6JwTcBBG+xABA=";
   };
 
   nativeBuildInputs = [
