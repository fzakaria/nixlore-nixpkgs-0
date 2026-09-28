From: "Vladislav Grechannik" <vgrechannik@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] element-web: 1.12.28 -> 1.12.29
Date: Mon, 28 Sep 2026 11:39:44 +0000
Message-ID: <567841.patch.98bad87a363f@nixpkgs.nixlore.dev>
In-Reply-To: <567841@nixpkgs.nixlore.dev>
References: <567841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567841/commits/98bad87a363f389d55c2308063c72ae7a11eb671
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/element-hq/element-web/compare/v1.12.28...v1.12.29

Changelog: https://github.com/element-hq/element-web/blob/v1.12.29/CHANGELOG.md
(cherry picked from commit 3bf5a0f631e40a6304d619a1083d44c929e823b0)
---
 pkgs/by-name/el/element-web-unwrapped/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/el/element-web-unwrapped/package.nix b/pkgs/by-name/el/element-web-unwrapped/package.nix
index c87da65129f2..d3885675af67 100644
--- a/pkgs/by-name/el/element-web-unwrapped/package.nix
+++ b/pkgs/by-name/el/element-web-unwrapped/package.nix
@@ -25,13 +25,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "element-web";
-  version = "1.12.28";
+  version = "1.12.29";
 
   src = fetchFromGitHub {
     owner = "element-hq";
     repo = "element-web";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-goP/f1Go7227R2euXu8aJrwHeUp84DQ+18ztyf4uXhM=";
+    hash = "sha256-0LiasFrVMnMX1Z4TcP+Eti58X7+ICksqKnerQKj2ayI=";
   };
 
   pnpmDeps = fetchPnpmDeps {
