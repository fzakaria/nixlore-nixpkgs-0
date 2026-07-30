From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.python-iso639: 2026.4.20 -> 2026.7.23
Date: Thu, 30 Jul 2026 19:15:59 +0000
Message-ID: <547499.patch.47f32cbdcef7@nixpkgs.nixlore.dev>
In-Reply-To: <547499@nixpkgs.nixlore.dev>
References: <547499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547499/commits/47f32cbdcef76c1821325121c335e682bc3aee7c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/python-iso639/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/python-iso639/default.nix b/pkgs/development/python-modules/python-iso639/default.nix
index c30777c78f1f..786017181de2 100644
--- a/pkgs/development/python-modules/python-iso639/default.nix
+++ b/pkgs/development/python-modules/python-iso639/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "python-iso639";
-  version = "2026.4.20";
+  version = "2026.7.23";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "jacksonllee";
     repo = "iso639";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-aXckFcWG8zcP9GELTT5eHnQzklAYG70LyX34fhVGdTo=";
+    hash = "sha256-6pJmSUbX1HTPYi7zww7gdXZAztRoWePNovvl3Se8SLI=";
   };
 
   build-system = [ setuptools ];
