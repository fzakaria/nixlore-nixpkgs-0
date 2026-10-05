From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.pytest-golden: 1.0.1 -> 1.0.2
Date: Mon, 05 Oct 2026 01:56:38 +0000
Message-ID: <570349.patch.a2056e5b9935@nixpkgs.nixlore.dev>
In-Reply-To: <570349@nixpkgs.nixlore.dev>
References: <570349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570349/commits/a2056e5b9935dd1d408c9f42ab58650d71c3c7cf
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pytest-golden/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pytest-golden/default.nix b/pkgs/development/python-modules/pytest-golden/default.nix
index 45114a76a0e9..2c09523cf1a5 100644
--- a/pkgs/development/python-modules/pytest-golden/default.nix
+++ b/pkgs/development/python-modules/pytest-golden/default.nix
@@ -12,14 +12,14 @@
 
 buildPythonPackage rec {
   pname = "pytest-golden";
-  version = "1.0.1";
+  version = "1.0.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "oprypin";
     repo = "pytest-golden";
     tag = "v${version}";
-    hash = "sha256-mjb8lBAoZxwUCN4AIMK/n70aC41Y4IV/+hrW11S9rcw=";
+    hash = "sha256-E8H9HmTbWft5SDPUbuD9zRDRm7gHJsvWJfm9jznd1tY=";
   };
 
   pythonRelaxDeps = [ "testfixtures" ];
