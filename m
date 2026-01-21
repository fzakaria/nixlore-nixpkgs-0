From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python313Packages.playwright-stealth: 2.0.0 -> 2.0.1
Date: Wed, 21 Jan 2026 10:09:06 +0000
Message-ID: <482228.patch.19bbe33e3d1c@nixpkgs.nixlore.dev>
In-Reply-To: <482228@nixpkgs.nixlore.dev>
References: <482228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482228/commits/19bbe33e3d1c22d052f5d99bf81a0bbac2f7d4b8
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/playwright-stealth/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/playwright-stealth/default.nix b/pkgs/development/python-modules/playwright-stealth/default.nix
index b9ef5c86e47f..f8202b840722 100644
--- a/pkgs/development/python-modules/playwright-stealth/default.nix
+++ b/pkgs/development/python-modules/playwright-stealth/default.nix
@@ -8,13 +8,13 @@
 
 buildPythonPackage rec {
   pname = "playwright-stealth";
-  version = "2.0.0";
+  version = "2.0.1";
   pyproject = true;
 
   src = fetchPypi {
     pname = "playwright_stealth";
     inherit version;
-    hash = "sha256-T0TUFtQiZomJWk0c+0Do0TchbAyXEOqPhLri2/EYb8U=";
+    hash = "sha256-o29zXWFGnBK9oXm1jV/EIou+5hyc9bE0OxSXpf1R7Bo=";
   };
 
   build-system = [ poetry-core ];
