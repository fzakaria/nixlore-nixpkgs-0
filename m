From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 081/100] python3Packages.python-google-weather-api: 0.0.10 -> 0.0.11
Date: Thu, 03 Dec 2026 01:25:42 +0000
Message-ID: <596878.patch.cb46d2f4ce42@nixpkgs.nixlore.dev>
In-Reply-To: <596878@nixpkgs.nixlore.dev>
References: <596878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596878/commits/cb46d2f4ce426bbc3ebc27c0a2892869f7ab8cf3
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/tronikos/python-google-weather-api/compare/v0.0.10...v0.0.11

Changelog: https://github.com/tronikos/python-google-weather-api/releases/tag/v0.0.11
---
 .../python-modules/python-google-weather-api/default.nix      | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/python-google-weather-api/default.nix b/pkgs/development/python-modules/python-google-weather-api/default.nix
index b673d54cf891..08c971b6ac6d 100644
--- a/pkgs/development/python-modules/python-google-weather-api/default.nix
+++ b/pkgs/development/python-modules/python-google-weather-api/default.nix
@@ -12,14 +12,14 @@
 
 buildPythonPackage rec {
   pname = "python-google-weather-api";
-  version = "0.0.10";
+  version = "0.0.11";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "tronikos";
     repo = "python-google-weather-api";
     tag = "v${version}";
-    hash = "sha256-ypM6TLrDMfNnaOsL8bLT+E6J/Qxv53S9BPHsCy9qGik=";
+    hash = "sha256-jHM+t+pJSNERgByH1sA1ZMTD7GZVBCQYugyjl69kGvA=";
   };
 
   build-system = [ setuptools ];
