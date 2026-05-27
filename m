From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mistral-vibe: 2.11.0 -> 2.11.1
Date: Wed, 27 May 2026 16:26:48 +0000
Message-ID: <524911.patch.5f904917237e@nixpkgs.nixlore.dev>
In-Reply-To: <524911@nixpkgs.nixlore.dev>
References: <524911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524911/commits/5f904917237e7c7da53d7ef9d9cbb53ba8f20cab
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/mistralai/mistral-vibe/compare/v2.11.0...v2.11.1

Changelog: https://github.com/mistralai/mistral-vibe/blob/v2.11.1/CHANGELOG.md
---
 pkgs/by-name/mi/mistral-vibe/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mi/mistral-vibe/package.nix b/pkgs/by-name/mi/mistral-vibe/package.nix
index f29d326ddb85..d9e96df5b6b4 100644
--- a/pkgs/by-name/mi/mistral-vibe/package.nix
+++ b/pkgs/by-name/mi/mistral-vibe/package.nix
@@ -28,7 +28,7 @@ let
 in
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "mistral-vibe";
-  version = "2.11.0";
+  version = "2.11.1";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -36,7 +36,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
     owner = "mistralai";
     repo = "mistral-vibe";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-s0mgWOKO+kKwJivnZw2IJRhGRET000ApvuhK6OovIIw=";
+    hash = "sha256-7JVX2FmAJi9h6a3p4+X1Kpn0lrKAmNR1Vmr9i4N6Sl8=";
   };
 
   build-system = with python3Packages; [
