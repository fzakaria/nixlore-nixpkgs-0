From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 042/100] python3Packages.pynintendoauth: 1.0.2 -> 1.0.3
Date: Wed, 05 Aug 2026 17:37:48 +0000
Message-ID: <549606.patch.727d2af1cee4@nixpkgs.nixlore.dev>
In-Reply-To: <549606@nixpkgs.nixlore.dev>
References: <549606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549606/commits/727d2af1cee4951b8060b9ed884e5d16804a3e82
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/pantherale0/pynintendoauth/releases/tag/1.0.3
---
 pkgs/development/python-modules/pynintendoauth/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pynintendoauth/default.nix b/pkgs/development/python-modules/pynintendoauth/default.nix
index c235e38e9f30..f6ee787ebcdd 100644
--- a/pkgs/development/python-modules/pynintendoauth/default.nix
+++ b/pkgs/development/python-modules/pynintendoauth/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage rec {
   pname = "pynintendoauth";
-  version = "1.0.2";
+  version = "1.0.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pantherale0";
     repo = "pynintendoauth";
     tag = version;
-    hash = "sha256-1GCeFaHHdU98ar6QLwyBI7Smzlj5XvyqPhC7Ev8uvmE=";
+    hash = "sha256-g3uE+QrYottgNETHgRmtXaw+qWpG1c40GqCFRgRLDbQ=";
   };
 
   postPatch = ''
