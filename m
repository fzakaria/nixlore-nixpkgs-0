From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.equinox: 0.13.1 -> 0.13.2
Date: Thu, 09 Oct 2025 11:42:36 +0000
Message-ID: <450252.patch.77c782c61b17@nixpkgs.nixlore.dev>
In-Reply-To: <450252@nixpkgs.nixlore.dev>
References: <450252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450252/commits/77c782c61b178b0b3d8b6cd31fb533bf12e32bd3
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/patrick-kidger/equinox/compare/v0.13.1...v0.13.2

Changelog: https://github.com/patrick-kidger/equinox/releases/tag/v0.13.2
---
 pkgs/development/python-modules/equinox/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/equinox/default.nix b/pkgs/development/python-modules/equinox/default.nix
index bd32fa99bbb2..d21a6774342c 100644
--- a/pkgs/development/python-modules/equinox/default.nix
+++ b/pkgs/development/python-modules/equinox/default.nix
@@ -22,14 +22,14 @@
 
 buildPythonPackage rec {
   pname = "equinox";
-  version = "0.13.1";
+  version = "0.13.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "patrick-kidger";
     repo = "equinox";
     tag = "v${version}";
-    hash = "sha256-txgL5a+kKT28gAS8HianBgnnR+J25R2wrpRr8HEWCXA=";
+    hash = "sha256-d7IqRuohcZ3IYpbjm76Ir6I33zI5dnHvX5eX2WjSJQk=";
   };
 
   # Relax speed constraints on tests that can fail on busy builders
