From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 082/100] python3Packages.pyfirefly: fix version metadata
Date: Tue, 14 Jul 2026 15:39:52 +0000
Message-ID: <541843.patch.e53ce32d8b79@nixpkgs.nixlore.dev>
In-Reply-To: <541843@nixpkgs.nixlore.dev>
References: <541843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541843/commits/e53ce32d8b7914de18da6b15ebeeb74b9866c4fe
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyfirefly/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/pyfirefly/default.nix b/pkgs/development/python-modules/pyfirefly/default.nix
index 401c52be868c..faf096148a8f 100644
--- a/pkgs/development/python-modules/pyfirefly/default.nix
+++ b/pkgs/development/python-modules/pyfirefly/default.nix
@@ -7,6 +7,7 @@
   lib,
   mashumaro,
   orjson,
+  pyprojectVersionPatchHook,
   pytest-cov-stub,
   pytestCheckHook,
   syrupy,
@@ -25,6 +26,8 @@ buildPythonPackage rec {
     hash = "sha256-RrVjXhV42DBvmTcZMowmHXN5K4nZfKPT/CDbvf1tOAQ=";
   };
 
+  nativeBuildInputs = [ pyprojectVersionPatchHook ];
+
   build-system = [ hatchling ];
 
   dependencies = [
