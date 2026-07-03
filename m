From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] python3Packages.stix2: 3.0.1 -> 3.0.2
Date: Fri, 03 Jul 2026 20:40:46 +0000
Message-ID: <538228.patch.1e2886dfa3cb@nixpkgs.nixlore.dev>
In-Reply-To: <538228@nixpkgs.nixlore.dev>
References: <538228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538228/commits/1e2886dfa3cb4bb44b29a2686b700bd652edefba
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/oasis-open/cti-python-stix2/compare/v3.0.1...v3.0.2

Changelog: https://github.com/oasis-open/cti-python-stix2/blob/v3.0.2/CHANGELOG
---
 pkgs/development/python-modules/stix2/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/stix2/default.nix b/pkgs/development/python-modules/stix2/default.nix
index 566aa323c98d..ad5504cf6804 100644
--- a/pkgs/development/python-modules/stix2/default.nix
+++ b/pkgs/development/python-modules/stix2/default.nix
@@ -16,14 +16,14 @@
 
 buildPythonPackage rec {
   pname = "stix2";
-  version = "3.0.1";
+  version = "3.0.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "oasis-open";
     repo = "cti-python-stix2";
     tag = "v${version}";
-    hash = "sha256-1bILZUZgPOWmFWRu4p/fmgi4QPEE1lFQH9mxoWd/saI=";
+    hash = "sha256-qm6VFufD9A4rSBHaDkqeYqOLRvE97SY0++o4ND0l3I0=";
   };
 
   build-system = [ setuptools ];
