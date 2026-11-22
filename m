From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.yolink-api: 0.6.5 -> 0.6.6
Date: Sun, 22 Nov 2026 13:50:37 +0000
Message-ID: <591739.patch.3f0062053ac6@nixpkgs.nixlore.dev>
In-Reply-To: <591739@nixpkgs.nixlore.dev>
References: <591739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591739/commits/3f0062053ac625d7172f782ec8f29da31f419b06
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/YoSmart-Inc/yolink-api/compare/v0.6.5...v0.6.6

Changelog: https://github.com/YoSmart-Inc/yolink-api/releases/tag/v0.6.6
---
 pkgs/development/python-modules/yolink-api/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/yolink-api/default.nix b/pkgs/development/python-modules/yolink-api/default.nix
index 8c68171be3ae..59b8c78ca639 100644
--- a/pkgs/development/python-modules/yolink-api/default.nix
+++ b/pkgs/development/python-modules/yolink-api/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "yolink-api";
-  version = "0.6.5";
+  version = "0.6.6";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "YoSmart-Inc";
     repo = "yolink-api";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-2nZNrCLxgO/pwjZZQYb3C4ImVn70WRa+THbi4iRDgJw=";
+    hash = "sha256-M7PE1ykY6gJZ15toIfvREP636yLSz7Y2389wZJrTQZA=";
   };
 
   build-system = [ setuptools ];
