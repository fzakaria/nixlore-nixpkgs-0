From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] python3Packages.asusrouter: 1.21.0 -> 1.21.1
Date: Mon, 08 Dec 2025 23:34:47 +0000
Message-ID: <469119.patch.fa01919c6183@nixpkgs.nixlore.dev>
In-Reply-To: <469119@nixpkgs.nixlore.dev>
References: <469119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469119/commits/fa01919c61832be176a088f2239d53238e44a88a
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/Vaskivskyi/asusrouter/releases/tag/1.21.1
---
 pkgs/development/python-modules/asusrouter/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/asusrouter/default.nix b/pkgs/development/python-modules/asusrouter/default.nix
index 85344c68253c..fffac4b05163 100644
--- a/pkgs/development/python-modules/asusrouter/default.nix
+++ b/pkgs/development/python-modules/asusrouter/default.nix
@@ -12,14 +12,14 @@
 
 buildPythonPackage rec {
   pname = "asusrouter";
-  version = "1.21.0";
+  version = "1.21.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Vaskivskyi";
     repo = "asusrouter";
     tag = version;
-    hash = "sha256-SMQ1jEEMRngl0idWXi7R7KinxR9NnH39vB/itVi7A4A=";
+    hash = "sha256-y7qJOwKPbVadaiOPyQ7JSrZeOgMDlurONLSvDLauuLI=";
   };
 
   postPatch = ''
