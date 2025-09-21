From: "Fabian Affolter" <fabian@affolter-engineering.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python313Packages.uvicorn: 0.35.0 -> 0.36.0
Date: Sun, 21 Sep 2025 13:19:19 +0000
Message-ID: <444962.patch.b32008b6e710@nixpkgs.nixlore.dev>
In-Reply-To: <444962@nixpkgs.nixlore.dev>
References: <444962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444962/commits/b32008b6e71053298d03680f471d2b4ceaad2957
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/encode/uvicorn/compare/0.35.0...0.36.0

Changelog: https://github.com/encode/uvicorn/blob/0.36.0/CHANGELOG.md
---
 pkgs/development/python-modules/uvicorn/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/uvicorn/default.nix b/pkgs/development/python-modules/uvicorn/default.nix
index ed7eb42839f7..b994df1b0ede 100644
--- a/pkgs/development/python-modules/uvicorn/default.nix
+++ b/pkgs/development/python-modules/uvicorn/default.nix
@@ -18,7 +18,7 @@
 
 buildPythonPackage rec {
   pname = "uvicorn";
-  version = "0.35.0";
+  version = "0.36.0";
   disabled = pythonOlder "3.8";
 
   pyproject = true;
@@ -27,7 +27,7 @@ buildPythonPackage rec {
     owner = "encode";
     repo = "uvicorn";
     tag = version;
-    hash = "sha256-6tuLL0KMggujYI97HSSBHjiLrePwEkxFHjq2HWl8kqE=";
+    hash = "sha256-jbn+nDBKzHchXkduRjlNdAMqho1gVQlA6tc7VHAfNS4=";
   };
 
   outputs = [
