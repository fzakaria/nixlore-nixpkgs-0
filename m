From: "Daniel Horecki" <morr@morr.pl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.sphinx-prompt: relax requests dependency
Date: Tue, 07 Oct 2025 16:33:23 +0000
Message-ID: <449564.patch.700ac7fc01ad@nixpkgs.nixlore.dev>
In-Reply-To: <449564@nixpkgs.nixlore.dev>
References: <449564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449564/commits/700ac7fc01ad08f4b2c6cd3660f14060d4eaca99
X-GitHub-Login: dashmoho
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/sphinx-prompt/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/sphinx-prompt/default.nix b/pkgs/development/python-modules/sphinx-prompt/default.nix
index 85d73da632b6..40bcd6d0603a 100644
--- a/pkgs/development/python-modules/sphinx-prompt/default.nix
+++ b/pkgs/development/python-modules/sphinx-prompt/default.nix
@@ -41,6 +41,8 @@ buildPythonPackage rec {
 
   nativeCheckInputs = [ pytestCheckHook ];
 
+  pythonRelaxDeps = [ "requests" ];
+
   meta = with lib; {
     description = "Sphinx extension for creating unselectable prompt";
     homepage = "https://github.com/sbrunner/sphinx-prompt";
