From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.flask-security: 5.7.0 -> 5.7.1
Date: Wed, 26 Nov 2025 09:24:46 +0000
Message-ID: <465197.patch.12721c8660f4@nixpkgs.nixlore.dev>
In-Reply-To: <465197@nixpkgs.nixlore.dev>
References: <465197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465197/commits/12721c8660f49e5d1288e32d57d7043b0473d7c0
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 27e7d3007ff7ffd063f83125f75f83f16b234d45)
---
 pkgs/development/python-modules/flask-security/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/flask-security/default.nix b/pkgs/development/python-modules/flask-security/default.nix
index d3f297a87a5f..befd5d161351 100644
--- a/pkgs/development/python-modules/flask-security/default.nix
+++ b/pkgs/development/python-modules/flask-security/default.nix
@@ -52,7 +52,7 @@
 
 buildPythonPackage rec {
   pname = "flask-security";
-  version = "5.7.0";
+  version = "5.7.1";
   pyproject = true;
 
   disabled = pythonOlder "3.10";
@@ -61,7 +61,7 @@ buildPythonPackage rec {
     owner = "pallets-eco";
     repo = "flask-security";
     tag = version;
-    hash = "sha256-y8qj9Ahb0J//15yWQ9iXkwTiuCTQlLFKriw9DUmEv/M=";
+    hash = "sha256-XxlSkD9mWNcaHi9WvNtOayvFCOZMOznnLzdXvjxfKP8=";
   };
 
   build-system = [ flit-core ];
