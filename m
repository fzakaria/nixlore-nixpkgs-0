From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.a2a-sdk: 1.2.3 -> 1.3.0
Date: Mon, 02 Nov 2026 12:04:25 +0000
Message-ID: <582205.patch.2b41e0e71016@nixpkgs.nixlore.dev>
In-Reply-To: <582205@nixpkgs.nixlore.dev>
References: <582205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582205/commits/2b41e0e7101629be7b008b23d1e7f109765461f4
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/a2aproject/a2a-python/compare/v1.2.3...v1.3.0

Changelog: https://github.com/a2aproject/a2a-python/blob/v1.3.0/CHANGELOG.md
---
 pkgs/development/python-modules/a2a-sdk/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/a2a-sdk/default.nix b/pkgs/development/python-modules/a2a-sdk/default.nix
index 0a5c78fd1f60..d81d3c28b450 100644
--- a/pkgs/development/python-modules/a2a-sdk/default.nix
+++ b/pkgs/development/python-modules/a2a-sdk/default.nix
@@ -38,14 +38,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "a2a-sdk";
-  version = "1.2.3";
+  version = "1.3.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "a2aproject";
     repo = "a2a-python";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-s6/Z4jzwnZWd3ZnowbH5w3AX5VkqPc31bT3ojIOHLYs=";
+    hash = "sha256-aos3BkqqGIP3BgfUEE4iTYUavPvw/V+xlIpfdypkMdw=";
   };
 
   build-system = [
