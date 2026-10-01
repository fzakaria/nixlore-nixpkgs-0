From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cyclonedx-python: 7.4.0 -> 7.5.0
Date: Thu, 01 Oct 2026 23:01:42 +0000
Message-ID: <569219.patch.91c855b4ef8e@nixpkgs.nixlore.dev>
In-Reply-To: <569219@nixpkgs.nixlore.dev>
References: <569219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569219/commits/91c855b4ef8e5eaf9dc1ebfd8af8a94435e8603a
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/CycloneDX/cyclonedx-python/compare/v7.4.0...v7.5.0

Changelog: https://github.com/CycloneDX/cyclonedx-python/releases/tag/v7.5.0
---
 pkgs/by-name/cy/cyclonedx-python/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/cy/cyclonedx-python/package.nix b/pkgs/by-name/cy/cyclonedx-python/package.nix
index ae4c10d1c5a3..49b850e41360 100644
--- a/pkgs/by-name/cy/cyclonedx-python/package.nix
+++ b/pkgs/by-name/cy/cyclonedx-python/package.nix
@@ -6,14 +6,14 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "cyclonedx-python";
-  version = "7.4.0";
+  version = "7.5.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "CycloneDX";
     repo = "cyclonedx-python";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-tyYMofGXtnk0tAaryhdcSaZxi8LDVJmuUMGeO6v0zdg=";
+    hash = "sha256-OF3ALdzTIjha+TmU92BRpKclJ4Iaeg1A3lAUD4Ss8fg=";
   };
 
   build-system = with python3Packages; [ poetry-core ];
