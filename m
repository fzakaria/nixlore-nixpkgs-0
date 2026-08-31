From: "Felix Singer" <felixsinger@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] yanic: Let all references point to Codeberg
Date: Mon, 31 Aug 2026 18:00:31 +0000
Message-ID: <558487.patch.bf8f862376c8@nixpkgs.nixlore.dev>
In-Reply-To: <558487@nixpkgs.nixlore.dev>
References: <558487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558487/commits/bf8f862376c8cc8528f64ce7e2b2a3c223e9fb3a
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The repository on GitHub was archived and Codeberg is used now. So
update all references, including git repository, homepage and
changelog.

Signed-off-by: Felix Singer <felixsinger@posteo.net>
(cherry picked from commit cd04f2a5f1d33f89ef12f9a1c2337d000eea4b3a)
---
 pkgs/by-name/ya/yanic/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ya/yanic/package.nix b/pkgs/by-name/ya/yanic/package.nix
index 18a5408c91f2..3f8693417862 100644
--- a/pkgs/by-name/ya/yanic/package.nix
+++ b/pkgs/by-name/ya/yanic/package.nix
@@ -2,7 +2,7 @@
   lib,
   stdenv,
   buildGoModule,
-  fetchFromGitHub,
+  fetchFromCodeberg,
   installShellFiles,
 }:
 
@@ -10,7 +10,7 @@ buildGoModule (finalAttrs: {
   pname = "yanic";
   version = "1.8.3";
 
-  src = fetchFromGitHub {
+  src = fetchFromCodeberg {
     owner = "FreifunkBremen";
     repo = "yanic";
     rev = "v${finalAttrs.version}";
@@ -36,8 +36,8 @@ buildGoModule (finalAttrs: {
 
   meta = {
     description = "Tool to collect and aggregate respondd data";
-    homepage = "https://github.com/FreifunkBremen/yanic";
-    changelog = "https://github.com/FreifunkBremen/yanic/releases/tag/${finalAttrs.src.rev}";
+    homepage = "https://freifunkbremen.codeberg.page/yanic";
+    changelog = "https://codeberg.org/FreifunkBremen/yanic/releases/tag/${finalAttrs.src.rev}";
     license = lib.licenses.agpl3Only;
     maintainers = with lib.maintainers; [ herbetom ];
     mainProgram = "yanic";
