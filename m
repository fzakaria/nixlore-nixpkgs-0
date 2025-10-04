From: "qbisi" <qbisicwate@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pocl: 7.0 -> 7.0-unstable-2025-09-30
Date: Sat, 04 Oct 2025 10:51:08 +0000
Message-ID: <448511.patch.052c9b91b39f@nixpkgs.nixlore.dev>
In-Reply-To: <448511@nixpkgs.nixlore.dev>
References: <448511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448511/commits/052c9b91b39f2ff76a3b3bfe57f3e5d1d422ee9f
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update to unstable branch to support compiling with llvm21 and gcc15.
---
 pkgs/by-name/po/pocl/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/po/pocl/package.nix b/pkgs/by-name/po/pocl/package.nix
index fcefd7083229..24289dcd6eba 100644
--- a/pkgs/by-name/po/pocl/package.nix
+++ b/pkgs/by-name/po/pocl/package.nix
@@ -41,13 +41,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "pocl";
-  version = "7.0";
+  version = "7.0-unstable-2025-09-30";
 
   src = fetchFromGitHub {
     owner = "pocl";
     repo = "pocl";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-pyolM0SR6xiwhad7K0mX9I/PKbIa8Ltin0CYoA1U/qo=";
+    rev = "f24d07da32bdd639538d3016cad2ab920cd16ce3";
+    hash = "sha256-D7sMZ2B7Ex840ZhM07nrdnlek0HhI5GkvUNA4k5hsPk=";
   };
 
   postPatch = lib.optionalString stdenv.hostPlatform.isDarwin ''
