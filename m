From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] circup: 3.2.0 -> 3.2.1
Date: Mon, 23 Nov 2026 10:41:24 +0000
Message-ID: <592066.patch.e6bacf44466d@nixpkgs.nixlore.dev>
In-Reply-To: <592066@nixpkgs.nixlore.dev>
References: <592066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592066/commits/e6bacf44466d99c894e7e569b3c9f35578621bfb
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/adafruit/circup/compare/3.2.0...3.2.1

Changelog: https://github.com/adafruit/circup/releases/tag/3.2.1
---
 pkgs/by-name/ci/circup/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ci/circup/package.nix b/pkgs/by-name/ci/circup/package.nix
index 0f52f4ff0468..829068a12562 100644
--- a/pkgs/by-name/ci/circup/package.nix
+++ b/pkgs/by-name/ci/circup/package.nix
@@ -7,14 +7,14 @@
 
 python3.pkgs.buildPythonApplication (finalAttrs: {
   pname = "circup";
-  version = "3.2.0";
+  version = "3.2.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "adafruit";
     repo = "circup";
     tag = finalAttrs.version;
-    hash = "sha256-qNZyPetPjVHa+dnR3ln3fFlrGYtf7dNCymFslJjNpKk=";
+    hash = "sha256-oe5I6Lgwjux5vzVWY4REuphDcZuVUCnOA/5wD08lesI=";
   };
 
   pythonRelaxDeps = [ "semver" ];
