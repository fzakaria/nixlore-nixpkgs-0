From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.librehardwaremonitor-api: 1.12.0 -> 1.12.1
Date: Sun, 15 Nov 2026 14:55:23 +0000
Message-ID: <588622.patch.d032a9f245da@nixpkgs.nixlore.dev>
In-Reply-To: <588622@nixpkgs.nixlore.dev>
References: <588622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588622/commits/d032a9f245da9fa27182a587684f397572aba53c
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Sab44/librehardwaremonitor-api/compare/v1.12.0...v1.12.1
---
 .../python-modules/librehardwaremonitor-api/default.nix       | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/librehardwaremonitor-api/default.nix b/pkgs/development/python-modules/librehardwaremonitor-api/default.nix
index 1c9bd59f6f5b..74bd063de9f7 100644
--- a/pkgs/development/python-modules/librehardwaremonitor-api/default.nix
+++ b/pkgs/development/python-modules/librehardwaremonitor-api/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage rec {
   pname = "librehardwaremonitor-api";
-  version = "1.12.0";
+  version = "1.12.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Sab44";
     repo = "librehardwaremonitor-api";
     tag = "v${version}";
-    hash = "sha256-KwQjE+B7RJxk7AR2NmOic2qvQjrHHzUmNNRh72HS1VY=";
+    hash = "sha256-Wits//USXSYGaLLW26ffBROuaCrVtgLOirrdM32OJno=";
   };
 
   build-system = [ hatchling ];
