From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.rubicon-objc: 0.5.1 -> 0.5.2
Date: Sat, 30 Aug 2025 01:33:04 +0000
Message-ID: <438468.patch.f2f3b63550e9@nixpkgs.nixlore.dev>
In-Reply-To: <438468@nixpkgs.nixlore.dev>
References: <438468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438468/commits/f2f3b63550e9a898fea1ef6406bbec91f91f7f9f
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/beeware/rubicon-objc/compare/v0.5.1...v0.5.2

Changelog: https://github.com/beeware/rubicon-objc/releases/tag/v0.5.2
---
 pkgs/development/python-modules/rubicon-objc/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/rubicon-objc/default.nix b/pkgs/development/python-modules/rubicon-objc/default.nix
index d1349b7e9a40..4e9d1775a0c2 100644
--- a/pkgs/development/python-modules/rubicon-objc/default.nix
+++ b/pkgs/development/python-modules/rubicon-objc/default.nix
@@ -10,7 +10,7 @@
 
 buildPythonPackage rec {
   pname = "rubicon-objc";
-  version = "0.5.1";
+  version = "0.5.2";
   pyproject = true;
 
   disabled = pythonOlder "3.9";
@@ -19,7 +19,7 @@ buildPythonPackage rec {
     owner = "beeware";
     repo = "rubicon-objc";
     tag = "v${version}";
-    hash = "sha256-HnPp7VUrcTfkl5XdXYasydMqxhp7eb7r5RW/7yRWmko=";
+    hash = "sha256-ahlsY4eU9n+BRexE4wNVXMcgSiGW7pU25zJif9lGTUs=";
   };
 
   postPatch = ''
