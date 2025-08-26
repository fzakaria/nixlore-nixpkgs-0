From: "Fabian Affolter" <fabian@affolter-engineering.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.velbus-aio: 2025.5.0 -> 2025.8.0
Date: Tue, 26 Aug 2025 21:40:29 +0000
Message-ID: <437286.patch.de61bb9fd257@nixpkgs.nixlore.dev>
In-Reply-To: <437286@nixpkgs.nixlore.dev>
References: <437286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437286/commits/de61bb9fd257fdff6d6d5c626770317657880649
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Cereal2nd/velbus-aio/compare/2025.5.0...2025.8.0

Changelog: https://github.com/Cereal2nd/velbus-aio/releases/tag/2025.8.0
---
 pkgs/development/python-modules/velbus-aio/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/velbus-aio/default.nix b/pkgs/development/python-modules/velbus-aio/default.nix
index 7f44876d2b09..1d5bbaf9f39c 100644
--- a/pkgs/development/python-modules/velbus-aio/default.nix
+++ b/pkgs/development/python-modules/velbus-aio/default.nix
@@ -15,7 +15,7 @@
 
 buildPythonPackage rec {
   pname = "velbus-aio";
-  version = "2025.5.0";
+  version = "2025.8.0";
   pyproject = true;
 
   disabled = pythonOlder "3.9";
@@ -24,7 +24,7 @@ buildPythonPackage rec {
     owner = "Cereal2nd";
     repo = "velbus-aio";
     tag = version;
-    hash = "sha256-oRcTiFYWVOlM6jHuIUpE4OapWn/4VyWD+MYZI5pgW3s=";
+    hash = "sha256-Z8aQ7UciafWjK3bND846BgolWtOakJv63qzc1eB94dc=";
     fetchSubmodules = true;
   };
 
