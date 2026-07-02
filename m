From: "lukas-sgx" <lukas.soigneux@epitech.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nagstamon: 3.16.2 -> 3.18.2
Date: Thu, 02 Jul 2026 21:09:00 +0000
Message-ID: <537942.patch.f6c3e9f7d186@nixpkgs.nixlore.dev>
In-Reply-To: <537942@nixpkgs.nixlore.dev>
References: <537942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537942/commits/f6c3e9f7d1861bbb3589f0ecedfed5ecb7f04c3e
X-GitHub-Login: lukas-sgx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/HenriWahl/Nagstamon/compare/v3.16.2...v3.18.2

Changelog: https://github.com/HenriWahl/Nagstamon/releases/tag/v3.18.2
---
 pkgs/by-name/na/nagstamon/package.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/na/nagstamon/package.nix b/pkgs/by-name/na/nagstamon/package.nix
index 075bc3c814d6..64b3a880920c 100644
--- a/pkgs/by-name/na/nagstamon/package.nix
+++ b/pkgs/by-name/na/nagstamon/package.nix
@@ -7,14 +7,16 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "nagstamon";
-  version = "3.16.2";
+  version = "3.18.2";
   pyproject = true;
 
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "HenriWahl";
     repo = "Nagstamon";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-9w8ux+AeSg0vDhnk28/2eCE2zYLvAjD7mB0pJBMFs2I=";
+    hash = "sha256-ZA6gxV9zLKZ0g5v8CvnAuiYPhEDByz17kC54Idk9CYM=";
   };
 
   build-system = with python3Packages; [ setuptools ];
@@ -46,6 +48,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
     requests
     requests-kerberos
     setuptools
+    tzlocal
   ];
 
   nativeCheckInputs = with python3Packages; [
