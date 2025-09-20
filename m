From: "Fabian Affolter" <fabian@affolter-engineering.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.pypck: 0.8.10 -> 0.9.2
Date: Sat, 20 Sep 2025 07:24:30 +0000
Message-ID: <444552.patch.81d447d4f145@nixpkgs.nixlore.dev>
In-Reply-To: <444552@nixpkgs.nixlore.dev>
References: <444552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444552/commits/81d447d4f14516d98622ee562e08a83483bd4514
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/alengwenus/pypck/compare/0.8.10...0.9.2

Changelog: https://github.com/alengwenus/pypck/releases/tag/0.9.2
---
 pkgs/development/python-modules/pypck/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pypck/default.nix b/pkgs/development/python-modules/pypck/default.nix
index 240e3afc5287..98af26591a9d 100644
--- a/pkgs/development/python-modules/pypck/default.nix
+++ b/pkgs/development/python-modules/pypck/default.nix
@@ -12,7 +12,7 @@
 
 buildPythonPackage rec {
   pname = "pypck";
-  version = "0.8.10";
+  version = "0.9.2";
   pyproject = true;
 
   disabled = pythonOlder "3.11";
@@ -21,7 +21,7 @@ buildPythonPackage rec {
     owner = "alengwenus";
     repo = "pypck";
     tag = version;
-    hash = "sha256-0wwFkkIBQiRIdkMHsNHvqf1i5bzBNV7eP8uCWOk89oc=";
+    hash = "sha256-hnpnwXJNlip2FJQH/0VaKQ5FMKEGIQGUK01SFnGYA+k=";
   };
 
   postPatch = ''
