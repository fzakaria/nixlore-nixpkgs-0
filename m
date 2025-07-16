From: "Fabian Affolter" <fabian@affolter-engineering.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] python313Packages.asysocks: 0.2.13 -> 0.2.17
Date: Wed, 16 Jul 2025 21:22:52 +0000
Message-ID: <425922.patch.6eab1b61ca6f@nixpkgs.nixlore.dev>
In-Reply-To: <425922@nixpkgs.nixlore.dev>
References: <425922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425922/commits/6eab1b61ca6ff4bb3430cc5517bb655c594ed5a1
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/skelsec/asysocks/releases/tag/0.2.17
---
 pkgs/development/python-modules/asysocks/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/asysocks/default.nix b/pkgs/development/python-modules/asysocks/default.nix
index 97ad3303da4c..00f1adbfe759 100644
--- a/pkgs/development/python-modules/asysocks/default.nix
+++ b/pkgs/development/python-modules/asysocks/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage rec {
   pname = "asysocks";
-  version = "0.2.13";
+  version = "0.2.17";
   pyproject = true;
 
   disabled = pythonOlder "3.7";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-RBhbLEceY7cpMXOWfu87D15g7VzBt2UKMKlWnkn/Jfg=";
+    hash = "sha256-r6F7Sel8D3noBQE8fDYQ5k9NzIFOmUWT+1CGrWVCWTw=";
   };
 
   build-system = [ setuptools ];
