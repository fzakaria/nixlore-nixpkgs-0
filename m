From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] circup: 3.1.0 -> 3.2.0
Date: Thu, 19 Nov 2026 12:24:23 +0000
Message-ID: <590408.patch.499ad8eea8b0@nixpkgs.nixlore.dev>
In-Reply-To: <590408@nixpkgs.nixlore.dev>
References: <590408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590408/commits/499ad8eea8b002a3f51e13c0126aec47bf66381d
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/adafruit/circup/compare/3.1.0...3.2.0

Changelog: https://github.com/adafruit/circup/releases/tag/3.2.0
---
 pkgs/by-name/ci/circup/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ci/circup/package.nix b/pkgs/by-name/ci/circup/package.nix
index a5da7c57eb71..0f52f4ff0468 100644
--- a/pkgs/by-name/ci/circup/package.nix
+++ b/pkgs/by-name/ci/circup/package.nix
@@ -7,14 +7,14 @@
 
 python3.pkgs.buildPythonApplication (finalAttrs: {
   pname = "circup";
-  version = "3.1.0";
+  version = "3.2.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "adafruit";
     repo = "circup";
     tag = finalAttrs.version;
-    hash = "sha256-+/1lL5mVeVPFFLitLYIGzSxmnoizNxjb6+MYWreSijw=";
+    hash = "sha256-qNZyPetPjVHa+dnR3ln3fFlrGYtf7dNCymFslJjNpKk=";
   };
 
   pythonRelaxDeps = [ "semver" ];
