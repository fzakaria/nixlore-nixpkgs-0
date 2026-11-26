From: "Vladislav Grechannik" <vgrechannik@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lutris-unwrapped: 0.5.22 -> 0.5.23
Date: Thu, 26 Nov 2026 16:33:02 +0000
Message-ID: <593706.patch.b4f456191cac@nixpkgs.nixlore.dev>
In-Reply-To: <593706@nixpkgs.nixlore.dev>
References: <593706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593706/commits/b4f456191cac4cdba3a192a692545c2981cf9222
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/lutris/lutris/compare/v0.5.22...v0.5.23
(cherry picked from commit 3ea19a1b2bbafe4a9c520472fccca62709a850cc)
---
 pkgs/by-name/lu/lutris-unwrapped/package.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/lu/lutris-unwrapped/package.nix b/pkgs/by-name/lu/lutris-unwrapped/package.nix
index be15aa871010..0d2bc0c59fe6 100644
--- a/pkgs/by-name/lu/lutris-unwrapped/package.nix
+++ b/pkgs/by-name/lu/lutris-unwrapped/package.nix
@@ -63,13 +63,13 @@ let
 in
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "lutris-unwrapped";
-  version = "0.5.22";
+  version = "0.5.23";
 
   src = fetchFromGitHub {
     owner = "lutris";
     repo = "lutris";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-4mNknvfJQJEPZjQoNdKLQcW4CI93D6BUDPj8LtD940A=";
+    hash = "sha256-3kR7I9vG7bWbuqn5luomn3f6nuJIc+9z90NLXRFolRY=";
   };
 
   pyproject = false;
@@ -116,7 +116,6 @@ python3Packages.buildPythonApplication (finalAttrs: {
     pypresence
     pyyaml
     requests
-    protobuf
     moddb
   ];
 
