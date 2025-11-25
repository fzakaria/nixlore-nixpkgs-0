From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.enterpriseattack: 1.0.3 -> 1.0.4
Date: Tue, 25 Nov 2025 09:50:56 +0000
Message-ID: <464866.patch.655db4e4c447@nixpkgs.nixlore.dev>
In-Reply-To: <464866@nixpkgs.nixlore.dev>
References: <464866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464866/commits/655db4e4c44768114b72734883db996dd25fc0ca
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/xakepnz/enterpriseattack/compare/v1.0.3...v1.0.4

Changelog: https://github.com/xakepnz/enterpriseattack/releases/tag/v.1.0.4
---
 pkgs/development/python-modules/enterpriseattack/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/enterpriseattack/default.nix b/pkgs/development/python-modules/enterpriseattack/default.nix
index 986af55e1e67..fd2db5c2633c 100644
--- a/pkgs/development/python-modules/enterpriseattack/default.nix
+++ b/pkgs/development/python-modules/enterpriseattack/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage rec {
   pname = "enterpriseattack";
-  version = "1.0.3";
+  version = "1.0.4";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "xakepnz";
     repo = "enterpriseattack";
     tag = "v${version}";
-    hash = "sha256-9tEJVz6eO02/iwOHIjhcASfSd2t2W06JGzxSqepUYjk=";
+    hash = "sha256-OZ/nao2oiXzzWl/zQA5A3GpsRNobnHb4ubAsZvVITj0=";
   };
 
   build-system = [
