From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python313Packages.consolekit: pythonImportsCheck
Date: Sun, 28 Dec 2025 00:32:40 +0000
Message-ID: <474680.patch.ac2b23f07a6a@nixpkgs.nixlore.dev>
In-Reply-To: <474680@nixpkgs.nixlore.dev>
References: <474680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474680/commits/ac2b23f07a6a554c8d39cbf7ec1ffe76831fabfd
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/consolekit/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/consolekit/default.nix b/pkgs/development/python-modules/consolekit/default.nix
index 069603dc5fac..fbea830983a8 100644
--- a/pkgs/development/python-modules/consolekit/default.nix
+++ b/pkgs/development/python-modules/consolekit/default.nix
@@ -32,6 +32,8 @@ buildPythonPackage rec {
     typing-extensions
   ];
 
+  pythonImportsCheck = [ "consolekit" ];
+
   meta = {
     description = "Additional utilities for click";
     homepage = "https://github.com/domdfcoding/consolekit";
