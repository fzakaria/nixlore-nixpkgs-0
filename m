From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pyshp: 3.0.1 -> 3.0.2.post1
Date: Wed, 15 Oct 2025 04:08:51 +0000
Message-ID: <452149.patch.5b7c01d74e15@nixpkgs.nixlore.dev>
In-Reply-To: <452149@nixpkgs.nixlore.dev>
References: <452149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452149/commits/5b7c01d74e15d8407d370fd557a9848c27182a5b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyshp/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyshp/default.nix b/pkgs/development/python-modules/pyshp/default.nix
index 239113899107..9e3cb3c34620 100644
--- a/pkgs/development/python-modules/pyshp/default.nix
+++ b/pkgs/development/python-modules/pyshp/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage rec {
   pname = "pyshp";
-  version = "3.0.1";
+  version = "3.0.2.post1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "GeospatialPython";
     repo = "pyshp";
     tag = version;
-    hash = "sha256-/ziHRjMwzQe3rnMZW9FTT0fyFDPWSv+Tm+tNG67t4gE=";
+    hash = "sha256-iW8zE/ZRDzSD+uzcHhxey7MxRvWDML3t0/mevz/cvXQ=";
   };
 
   build-system = [ hatchling ];
