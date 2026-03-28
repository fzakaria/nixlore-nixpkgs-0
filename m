From: "isabel" <isabel@isabelroses.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] moonlight: 2026.3.2 -> 2026.3.3
Date: Sat, 28 Mar 2026 21:27:50 +0000
Message-ID: <504497.patch.1b59ef2f7f36@nixpkgs.nixlore.dev>
In-Reply-To: <504497@nixpkgs.nixlore.dev>
References: <504497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504497/commits/1b59ef2f7f3616a7265510743d91e541464d2f16
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/moonlight-mod/moonlight/compare/v2026.3.2...v2026.3.3

Changelog: https://raw.githubusercontent.com/moonlight-mod/moonlight/refs/tags/v2026.3.3/CHANGELOG.md
(cherry picked from commit 91d5732a5b70789a190cd3e0ed6092e5fee57aeb)
---
 pkgs/by-name/mo/moonlight/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mo/moonlight/package.nix b/pkgs/by-name/mo/moonlight/package.nix
index 55bc9ef69711..7e317a0915cb 100644
--- a/pkgs/by-name/mo/moonlight/package.nix
+++ b/pkgs/by-name/mo/moonlight/package.nix
@@ -14,13 +14,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "moonlight";
-  version = "2026.3.2";
+  version = "2026.3.3";
 
   src = fetchFromGitHub {
     owner = "moonlight-mod";
     repo = "moonlight";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-VcYHwjm5RUfvkABts5ZP+qqqxBHyiF6JwTcBBG+xABA=";
+    hash = "sha256-hGyUoAR0Pv6mkImRDlrnfYAucgJwg2phj6moxewf3aY=";
   };
 
   nativeBuildInputs = [
