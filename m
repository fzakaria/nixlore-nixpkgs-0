From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.yara-python: 4.5.4 -> 4.5.5
Date: Sat, 02 May 2026 10:00:06 +0000
Message-ID: <515808.patch.38742d028bad@nixpkgs.nixlore.dev>
In-Reply-To: <515808@nixpkgs.nixlore.dev>
References: <515808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515808/commits/38742d028bad057783b8e2859cbc62593c8bb998
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/VirusTotal/yara-python/compare/v4.5.4...v4.5.5

Changelog: https://github.com/VirusTotal/yara-python/releases/tag/v4.5.5
---
 pkgs/development/python-modules/yara-python/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/yara-python/default.nix b/pkgs/development/python-modules/yara-python/default.nix
index 0de4e4223aa5..6ffa11b8ec15 100644
--- a/pkgs/development/python-modules/yara-python/default.nix
+++ b/pkgs/development/python-modules/yara-python/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage rec {
   pname = "yara-python";
-  version = "4.5.4";
+  version = "4.5.5";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "VirusTotal";
     repo = "yara-python";
     tag = "v${version}";
-    hash = "sha256-2ZwLpkT46KNTQ1ymvMGjnrfHQaIy/rXid0kXoCBixXA=";
+    hash = "sha256-3MElqZALdwmyUA7xTWp6mG8mhRJuUZbYTkvvQc4UfVc=";
   };
 
   # undefined symbol: yr_finalize
