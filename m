From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] faiss: 1.15.0 -> 1.15.1
Date: Wed, 16 Sep 2026 19:31:27 +0000
Message-ID: <564001.patch.59666d238e9f@nixpkgs.nixlore.dev>
In-Reply-To: <564001@nixpkgs.nixlore.dev>
References: <564001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564001/commits/59666d238e9f0cb355a40c223f641b696e7e29cc
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/facebookresearch/faiss/compare/v1.15.0...v1.15.1

Changelog: https://github.com/facebookresearch/faiss/blob/v1.15.1/CHANGELOG.md
---
 pkgs/by-name/fa/faiss/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fa/faiss/package.nix b/pkgs/by-name/fa/faiss/package.nix
index 934f801fba54..31470674bf91 100644
--- a/pkgs/by-name/fa/faiss/package.nix
+++ b/pkgs/by-name/fa/faiss/package.nix
@@ -42,7 +42,7 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "faiss";
-  version = "1.15.0";
+  version = "1.15.1";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -53,7 +53,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "facebookresearch";
     repo = "faiss";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-cP13HRNa17KL5ZE6if8QmoyKQBLf8ckAa0bOaioEOgE=";
+    hash = "sha256-uqP/dygyFGUEXCIYpvUGWC35kPyn7ZsDkNTPU5hwxSk=";
   };
 
   nativeBuildInputs = [
