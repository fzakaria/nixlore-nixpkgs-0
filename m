From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.nrgkick-api: 1.7.1 -> 1.8.1
Date: Sat, 24 Oct 2026 19:27:04 +0000
Message-ID: <578454.patch.8c9e2d53d842@nixpkgs.nixlore.dev>
In-Reply-To: <578454@nixpkgs.nixlore.dev>
References: <578454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578454/commits/8c9e2d53d842d7ccb07fff3ef6237cc6c9b28b29
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/andijakl/nrgkick-api/releases/tag/v1.8.1
---
 pkgs/development/python-modules/nrgkick-api/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/nrgkick-api/default.nix b/pkgs/development/python-modules/nrgkick-api/default.nix
index 071b8ec2d115..32672c9cef5b 100644
--- a/pkgs/development/python-modules/nrgkick-api/default.nix
+++ b/pkgs/development/python-modules/nrgkick-api/default.nix
@@ -12,16 +12,18 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "nrgkick-api";
-  version = "1.7.1";
+  version = "1.8.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "andijakl";
     repo = "nrgkick-api";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ZOVSQOjFPVnm3xnkhp+KFC9YbASEfzB05VpSzKcXJiU=";
+    hash = "sha256-jwH9C7+eMCUAPTJjgdXUw3icdgzzx4nuD+zDc2MGnBI=";
   };
 
+  pythonRelaxDeps = [ "aiohttp" ];
+
   build-system = [ setuptools ];
 
   dependencies = [ aiohttp ];
