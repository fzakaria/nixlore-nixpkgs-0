From: "Winter M" <winter@antithesis.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] python3Packages.aioresponses: add missing dependency on packaging
Date: Tue, 04 Nov 2025 18:56:25 +0000
Message-ID: <458558.patch.4ad918f0d392@nixpkgs.nixlore.dev>
In-Reply-To: <458558@nixpkgs.nixlore.dev>
References: <458558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458558/commits/4ad918f0d392d8bef7dd821eda31ff68201537d7
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/aioresponses/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/aioresponses/default.nix b/pkgs/development/python-modules/aioresponses/default.nix
index 8ea485bfbce0..b634912fc09b 100644
--- a/pkgs/development/python-modules/aioresponses/default.nix
+++ b/pkgs/development/python-modules/aioresponses/default.nix
@@ -10,6 +10,7 @@
 
   # dependencies
   aiohttp,
+  packaging,
 
   # tests
   ddt,
@@ -33,7 +34,7 @@ buildPythonPackage rec {
     setuptools
   ];
 
-  propagatedBuildInputs = [ aiohttp ];
+  propagatedBuildInputs = [ aiohttp packaging ];
 
   pythonImportsCheck = [ "aioresponses" ];
 
