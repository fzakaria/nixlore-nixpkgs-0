From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.aiobroadlink: 0.1.3 -> 0.1.4
Date: Wed, 30 Sep 2026 11:06:17 +0000
Message-ID: <568592.patch.388535e05917@nixpkgs.nixlore.dev>
In-Reply-To: <568592@nixpkgs.nixlore.dev>
References: <568592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568592/commits/388535e059178f6bd5363d70243a0ff396bcf052
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/aiobroadlink/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aiobroadlink/default.nix b/pkgs/development/python-modules/aiobroadlink/default.nix
index e0d501b5faa5..b25c161fd9a7 100644
--- a/pkgs/development/python-modules/aiobroadlink/default.nix
+++ b/pkgs/development/python-modules/aiobroadlink/default.nix
@@ -8,12 +8,12 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "aiobroadlink";
-  version = "0.1.3";
+  version = "0.1.4";
   pyproject = true;
 
   src = fetchPypi {
     inherit (finalAttrs) pname version;
-    hash = "sha256-uTUtDhL9VtWZE+Y6ZJY4prmlE+Yh2UrCg5+eSyAQzMk=";
+    hash = "sha256-3/IGp1gYfLNBkJuh8JJ/Wy73aJW61O0imM5w4HneZH0=";
   };
 
   build-system = [ setuptools ];
