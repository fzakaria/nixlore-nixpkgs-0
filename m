From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/11] home-assistant.python.pkgs.pytest-homeassistant-custom-component: 0.13.313 -> 0.13.314
Date: Fri, 06 Feb 2026 23:06:39 +0000
Message-ID: <487789.patch.67c86052c5d4@nixpkgs.nixlore.dev>
In-Reply-To: <487789@nixpkgs.nixlore.dev>
References: <487789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487789/commits/67c86052c5d41ed158e35995ce13d26eeb7d77a6
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/MatthewFlamm/pytest-homeassistant-custom-component/compare/0.13.313...0.13.314

Changelog: https://github.com/MatthewFlamm/pytest-homeassistant-custom-component/blob/0.13.314/CHANGELOG.md
---
 .../home-assistant/pytest-homeassistant-custom-component.nix  | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/home-assistant/pytest-homeassistant-custom-component.nix b/pkgs/servers/home-assistant/pytest-homeassistant-custom-component.nix
index 86e4e7322acc..54c9cd20cfac 100644
--- a/pkgs/servers/home-assistant/pytest-homeassistant-custom-component.nix
+++ b/pkgs/servers/home-assistant/pytest-homeassistant-custom-component.nix
@@ -18,7 +18,7 @@
 
 buildPythonPackage rec {
   pname = "pytest-homeassistant-custom-component";
-  version = "0.13.313";
+  version = "0.13.314";
   pyproject = true;
 
   disabled = pythonOlder "3.13";
@@ -27,7 +27,7 @@ buildPythonPackage rec {
     owner = "MatthewFlamm";
     repo = "pytest-homeassistant-custom-component";
     tag = version;
-    hash = "sha256-8KUWwMYguS73qc0ZpRgRUWHr9TavNcYyqme5I+VZ8Ng=";
+    hash = "sha256-S7IAFz2wljnoaOTa0/oEY/sZredLPtycp2l6EyZihEE=";
   };
 
   build-system = [ setuptools ];
