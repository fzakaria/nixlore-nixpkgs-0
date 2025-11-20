From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.cfgv: 3.4.0 -> 3.5.0
Date: Thu, 20 Nov 2025 08:43:48 +0000
Message-ID: <463415.patch.16453a39a9e0@nixpkgs.nixlore.dev>
In-Reply-To: <463415@nixpkgs.nixlore.dev>
References: <463415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463415/commits/16453a39a9e0458604bdce2ab5b68d96d5db997b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/cfgv/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/cfgv/default.nix b/pkgs/development/python-modules/cfgv/default.nix
index f4692158a9d9..4e15f1bd81cb 100644
--- a/pkgs/development/python-modules/cfgv/default.nix
+++ b/pkgs/development/python-modules/cfgv/default.nix
@@ -8,7 +8,7 @@
 
 buildPythonPackage rec {
   pname = "cfgv";
-  version = "3.4.0";
+  version = "3.5.0";
   format = "setuptools";
 
   disabled = pythonOlder "3.8";
@@ -17,7 +17,7 @@ buildPythonPackage rec {
     owner = "asottile";
     repo = "cfgv";
     tag = "v${version}";
-    hash = "sha256-P02j53dltwdrlUBG89AI+P2GkXYKTVrQNF15rZt58jw=";
+    hash = "sha256-ccCalTNVEHvh1gKhQgceD/yAScIEQy3ZKqndoWs7FQQ=";
   };
 
   nativeCheckInputs = [ pytestCheckHook ];
