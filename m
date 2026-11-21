From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pynrrd: 1.1.3 -> 1.1.4
Date: Sat, 21 Nov 2026 05:47:11 +0000
Message-ID: <591175.patch.04dbeb5455c9@nixpkgs.nixlore.dev>
In-Reply-To: <591175@nixpkgs.nixlore.dev>
References: <591175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591175/commits/04dbeb5455c9f8e7bf0de47a1cea84e70ad9bc78
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pynrrd/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pynrrd/default.nix b/pkgs/development/python-modules/pynrrd/default.nix
index 3f3d7a7a102b..96b10d3c8f57 100644
--- a/pkgs/development/python-modules/pynrrd/default.nix
+++ b/pkgs/development/python-modules/pynrrd/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage rec {
   pname = "pynrrd";
-  version = "1.1.3";
+  version = "1.1.4";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "mhe";
     repo = "pynrrd";
     tag = "v${version}";
-    hash = "sha256-qu3s3XswJCUchqYfYMuqIzI4sfeXrttvXSEW9/GSENA=";
+    hash = "sha256-6WJECFBvRuYM73ipmxuhuDAlE+s1/rvFxMCpdL+ts00=";
   };
 
   build-system = [ setuptools ];
