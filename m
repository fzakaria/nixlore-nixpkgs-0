From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python313Packages.cyclonedx-python-lib: remove disabled
Date: Sun, 26 Oct 2025 20:24:24 +0000
Message-ID: <455997.patch.bfc0010652f6@nixpkgs.nixlore.dev>
In-Reply-To: <455997@nixpkgs.nixlore.dev>
References: <455997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455997/commits/bfc0010652f64893e70954c94ad15744581ce0a9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Removed dependency on pythonOlder and disabled condition for version 3.9.
---
 .../python-modules/cyclonedx-python-lib/default.nix            | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/development/python-modules/cyclonedx-python-lib/default.nix b/pkgs/development/python-modules/cyclonedx-python-lib/default.nix
index 53e8e075d1e4..e885e4da84ad 100644
--- a/pkgs/development/python-modules/cyclonedx-python-lib/default.nix
+++ b/pkgs/development/python-modules/cyclonedx-python-lib/default.nix
@@ -11,7 +11,6 @@
   py-serializable,
   poetry-core,
   pytestCheckHook,
-  pythonOlder,
   requirements-parser,
   sortedcontainers,
   setuptools,
@@ -26,8 +25,6 @@ buildPythonPackage rec {
   version = "11.4.0";
   pyproject = true;
 
-  disabled = pythonOlder "3.9";
-
   src = fetchFromGitHub {
     owner = "CycloneDX";
     repo = "cyclonedx-python-lib";
