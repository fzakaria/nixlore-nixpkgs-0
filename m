From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.camel-converter: 6.0.1 -> 6.0.2
Date: Fri, 20 Nov 2026 20:43:31 +0000
Message-ID: <590989.patch.13c84ddc6663@nixpkgs.nixlore.dev>
In-Reply-To: <590989@nixpkgs.nixlore.dev>
References: <590989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590989/commits/13c84ddc66633bc6354b958446e9c8122bec96c1
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/sanders41/camel-converter/compare/v6.0.1...v6.0.2

Changelog: https://github.com/sanders41/camel-converter/releases/tag/v6.0.2
---
 pkgs/development/python-modules/camel-converter/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/camel-converter/default.nix b/pkgs/development/python-modules/camel-converter/default.nix
index 3b6c76b4542b..87585909eabe 100644
--- a/pkgs/development/python-modules/camel-converter/default.nix
+++ b/pkgs/development/python-modules/camel-converter/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "camel-converter";
-  version = "6.0.1";
+  version = "6.0.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "sanders41";
     repo = "camel-converter";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-XdJW1YzOEtLJQedc9tTcNZGhQoxv5B9r5YuvZDLpXuU=";
+    hash = "sha256-/VKiPXUHiLXu/dJhSHY8GfAX5VyxCSoXCpAH40GiqFs=";
   };
 
   build-system = [ hatchling ];
