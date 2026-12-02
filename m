From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.python-opendata-transport: 0.6.3 -> 0.7.0
Date: Wed, 02 Dec 2026 19:42:28 +0000
Message-ID: <596776.patch.a452392d7303@nixpkgs.nixlore.dev>
In-Reply-To: <596776@nixpkgs.nixlore.dev>
References: <596776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596776/commits/a452392d73033be907fe822604bb29b4ff08878b
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/home-assistant-ecosystem/python-opendata-transport/compare/0.6.3...0.7.0

Changelog: https://github.com/home-assistant-ecosystem/python-opendata-transport/releases/tag/0.7.0
---
 .../python-modules/python-opendata-transport/default.nix      | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/python-opendata-transport/default.nix b/pkgs/development/python-modules/python-opendata-transport/default.nix
index ddbf0ead2aa3..a8cc45e14831 100644
--- a/pkgs/development/python-modules/python-opendata-transport/default.nix
+++ b/pkgs/development/python-modules/python-opendata-transport/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "python-opendata-transport";
-  version = "0.6.3";
+  version = "0.7.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "home-assistant-ecosystem";
     repo = "python-opendata-transport";
     tag = finalAttrs.version;
-    hash = "sha256-lAiEmrzv3zkg1oRc0b5b5fkGYOD4cbkXFdduQSj/zrQ=";
+    hash = "sha256-mMlkRX7ZvJTN3u4HXTeKQIP4rWR8Tx0mR+Mm6symx0E=";
   };
 
   build-system = [ hatchling ];
