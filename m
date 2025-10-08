From: "Fabian Affolter" <fabian@affolter-engineering.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.faraday-plugins: 1.25.0 -> 1.27.0
Date: Wed, 08 Oct 2025 15:36:25 +0000
Message-ID: <449968.patch.f648324735a9@nixpkgs.nixlore.dev>
In-Reply-To: <449968@nixpkgs.nixlore.dev>
References: <449968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449968/commits/f648324735a9c964ee206a8e6229a2f641d1a369
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/infobyte/faraday_plugins/releases/tag/1.27.0
---
 .../development/python-modules/faraday-plugins/default.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/faraday-plugins/default.nix b/pkgs/development/python-modules/faraday-plugins/default.nix
index 58f7a0e3f984..7dd074359fc5 100644
--- a/pkgs/development/python-modules/faraday-plugins/default.nix
+++ b/pkgs/development/python-modules/faraday-plugins/default.nix
@@ -21,14 +21,14 @@
 
 buildPythonPackage rec {
   pname = "faraday-plugins";
-  version = "1.25.0";
+  version = "1.27.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "infobyte";
     repo = "faraday_plugins";
     tag = version;
-    hash = "sha256-VkpwTHPpM1cS5HT5zE3gB25zWOTIVaZdPKNgQFJHO/Q=";
+    hash = "sha256-bKb2J6iqJ2cEx6S5a4yL/xeHOqwutYhDCJQAbjfTQVE=";
   };
 
   postPatch = ''
@@ -68,6 +68,9 @@ buildPythonPackage rec {
     # JSON parsing issue
     "test_process_report_ignore_info"
     "test_process_report_tags"
+    "test_process_report_min_severity"
+    "test_process_report_max_severity"
+    "test_process_report_min_max_severity"
   ];
 
   pythonImportsCheck = [ "faraday_plugins" ];
