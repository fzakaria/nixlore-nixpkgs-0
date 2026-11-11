From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] python3Packages.python-engineio: 4.13.5 -> 4.15.1
Date: Wed, 11 Nov 2026 09:43:39 +0000
Message-ID: <586645.patch.407f0bca7b27@nixpkgs.nixlore.dev>
In-Reply-To: <586645@nixpkgs.nixlore.dev>
References: <586645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586645/commits/407f0bca7b271fa7c9490d7221fcd7d74f626591
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/miguelgrinberg/python-engineio/compare/v4.13.5...v4.15.1

Changelog: https://github.com/miguelgrinberg/python-engineio/blob/v4.15.1/CHANGES.md
---
 pkgs/development/python-modules/python-engineio/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/python-engineio/default.nix b/pkgs/development/python-modules/python-engineio/default.nix
index 4ce9944567f0..3b9005e0752e 100644
--- a/pkgs/development/python-modules/python-engineio/default.nix
+++ b/pkgs/development/python-modules/python-engineio/default.nix
@@ -19,14 +19,14 @@
 
 buildPythonPackage rec {
   pname = "python-engineio";
-  version = "4.13.5";
+  version = "4.15.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "miguelgrinberg";
     repo = "python-engineio";
     tag = "v${version}";
-    hash = "sha256-RK6biy3X5xEgltjV/EhpBcbUBeVcayCdYTEfy5cJPFw=";
+    hash = "sha256-eGpTAzOKuaCT+oj88RIkxXAQceNFnBG/9s6ht6GBNbw=";
   };
 
   build-system = [ setuptools ];
