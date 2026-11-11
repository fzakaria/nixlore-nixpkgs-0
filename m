From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] python3Packages.python-socketio: 5.17.0 -> 5.18.1
Date: Wed, 11 Nov 2026 09:43:40 +0000
Message-ID: <586645.patch.5dbff2ae5be2@nixpkgs.nixlore.dev>
In-Reply-To: <586645@nixpkgs.nixlore.dev>
References: <586645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586645/commits/5dbff2ae5be2147012dc446d0af3c49cbc1079de
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/miguelgrinberg/python-socketio/blob/v5.18.1/CHANGES.md
---
 pkgs/development/python-modules/python-socketio/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/python-socketio/default.nix b/pkgs/development/python-modules/python-socketio/default.nix
index 313f30d92091..a33bceed7a13 100644
--- a/pkgs/development/python-modules/python-socketio/default.nix
+++ b/pkgs/development/python-modules/python-socketio/default.nix
@@ -29,14 +29,14 @@
 
 buildPythonPackage rec {
   pname = "python-socketio";
-  version = "5.17.0";
+  version = "5.18.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "miguelgrinberg";
     repo = "python-socketio";
     tag = "v${version}";
-    hash = "sha256-6f/2hyyRFA61Bt5+2+cP+LfQzpoWSUDDvFvFoGWDbJI=";
+    hash = "sha256-6JvfpOHpHWLsZBdOgtNTO7jihNRbIlVhcoQldJZVsD0=";
   };
 
   build-system = [ setuptools ];
