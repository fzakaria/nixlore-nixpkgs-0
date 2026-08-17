From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.nox: 2026.07.11 -> 2026.08.10
Date: Mon, 17 Aug 2026 10:20:46 +0000
Message-ID: <553602.patch.b4bc1d61d927@nixpkgs.nixlore.dev>
In-Reply-To: <553602@nixpkgs.nixlore.dev>
References: <553602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553602/commits/b4bc1d61d927f23ebdc7aa8c91493bad4383c7eb
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/wntrblm/nox/compare/2026.07.11...2026.08.10

Changelog: https://github.com/wntrblm/nox/blob/2026.08.10/CHANGELOG.md
---
 pkgs/development/python-modules/nox/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/nox/default.nix b/pkgs/development/python-modules/nox/default.nix
index 301d18f67452..856c2fffa646 100644
--- a/pkgs/development/python-modules/nox/default.nix
+++ b/pkgs/development/python-modules/nox/default.nix
@@ -28,14 +28,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "nox";
-  version = "2026.07.11";
+  version = "2026.08.10";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "wntrblm";
     repo = "nox";
     tag = finalAttrs.version;
-    hash = "sha256-Ve9mKZ6C9X/SjscEIO11fyMqokjlYZqbqXWC1R1+Kmc=";
+    hash = "sha256-tPYOtLjH7P4ygFI6zshhB3Xy31hd/Z/XnzEGOWZul7M=";
   };
 
   build-system = [ hatchling ];
