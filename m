From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.influxdb3-python: 0.20.0 -> 0.21.0
Date: Fri, 28 Aug 2026 15:01:33 +0000
Message-ID: <557427.patch.2480b741002d@nixpkgs.nixlore.dev>
In-Reply-To: <557427@nixpkgs.nixlore.dev>
References: <557427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557427/commits/2480b741002de7e76da366526708ebe8a49bd425
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/InfluxCommunity/influxdb3-python/compare/v0.20.0...v0.21.0

Changelog: https://github.com/InfluxCommunity/influxdb3-python/releases/tag/v0.21.0
---
 pkgs/development/python-modules/influxdb3-python/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/influxdb3-python/default.nix b/pkgs/development/python-modules/influxdb3-python/default.nix
index d6d6312d5a43..e4a20b646c40 100644
--- a/pkgs/development/python-modules/influxdb3-python/default.nix
+++ b/pkgs/development/python-modules/influxdb3-python/default.nix
@@ -14,14 +14,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "influxdb3-python";
-  version = "0.20.0";
+  version = "0.21.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "InfluxCommunity";
     repo = "influxdb3-python";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-gCIaOE0k/h1Lb4wIuw+eOEjwdDJVc8tGd3Ql6JE+gmE=";
+    hash = "sha256-wSPsuER4YPH6wX5i1o1T4uEwoEdes3fJJrGVmZfV+jU=";
   };
 
   postPatch = ''
