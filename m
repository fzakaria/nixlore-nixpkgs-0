From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.ruff-format: 0.5.3 -> 0.5.4
Date: Fri, 02 Oct 2026 17:30:02 +0000
Message-ID: <569521.patch.4ed606f6ebc2@nixpkgs.nixlore.dev>
In-Reply-To: <569521@nixpkgs.nixlore.dev>
References: <569521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569521/commits/4ed606f6ebc2c199f40282cef063a62b9bca1402
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ruff-format/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/ruff-format/default.nix b/pkgs/development/python-modules/ruff-format/default.nix
index e8b29db84b72..dcb0fbb7b395 100644
--- a/pkgs/development/python-modules/ruff-format/default.nix
+++ b/pkgs/development/python-modules/ruff-format/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "ruff-format";
-  version = "0.5.3";
+  version = "0.5.4";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "reflex-dev";
     repo = "ruff-format";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-7XWeEcvbsVffaDbGDW2251qaZtUj6Sip3TEs9lytoo8=";
+    hash = "sha256-nhcp3FsV0S9MRnoCt5zYrZYoDg6R9ELYTdicLITVmUA=";
   };
 
   postPatch = ''
@@ -28,7 +28,7 @@ buildPythonPackage (finalAttrs: {
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit (finalAttrs) pname version src;
-    hash = "sha256-D19Irgy8kh14neAJDMlNRQ81qyYB8NNZ25wxjbUk7wk=";
+    hash = "sha256-UBEH7Wmuf46xS8oGEpdqh9Yq7jcwbZheE96D7rLMoe0=";
   };
 
   build-system = [
