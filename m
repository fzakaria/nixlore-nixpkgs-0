From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.airthings-cloud: 0.3.0 -> 0.3.1
Date: Thu, 22 Oct 2026 20:55:40 +0000
Message-ID: <577532.patch.1621add2f1ac@nixpkgs.nixlore.dev>
In-Reply-To: <577532@nixpkgs.nixlore.dev>
References: <577532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577532/commits/1621add2f1aca297e12980fef76be906c6af80a9
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Danielhiversen/pyAirthings/compare/0.3.0...0.3.1

Changelog: https://github.com/Danielhiversen/pyAirthings/releases/tag/0.3.1
---
 pkgs/development/python-modules/airthings-cloud/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/airthings-cloud/default.nix b/pkgs/development/python-modules/airthings-cloud/default.nix
index 53b4711acce1..6e90a8cd636f 100644
--- a/pkgs/development/python-modules/airthings-cloud/default.nix
+++ b/pkgs/development/python-modules/airthings-cloud/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "airthings-cloud";
-  version = "0.3.0";
+  version = "0.3.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Danielhiversen";
     repo = "pyAirthings";
     tag = finalAttrs.version;
-    hash = "sha256-8fB8bQ7GHPnNk4lVtP5yZ6ys3J2R+olqSPCPpGquWRk=";
+    hash = "sha256-HOhzMKYrKk3OvcfGc9/1Jrend/sjW0ZOmgNVr57jr7k=";
   };
 
   build-system = [ setuptools ];
