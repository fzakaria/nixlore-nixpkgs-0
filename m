From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pydaikin: 2.23.0 -> 2.24.0
Date: Sat, 14 Nov 2026 09:05:39 +0000
Message-ID: <588033.patch.c1fdf791d354@nixpkgs.nixlore.dev>
In-Reply-To: <588033@nixpkgs.nixlore.dev>
References: <588033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588033/commits/c1fdf791d354d675b0c4ab4c2964249d38865ca6
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/fredrike/pydaikin/compare/v2.23.0...v2.24.0

Changelog: https://github.com/fredrike/pydaikin/releases/tag/v2.24.0
---
 pkgs/development/python-modules/pydaikin/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pydaikin/default.nix b/pkgs/development/python-modules/pydaikin/default.nix
index 46c3ac0fc691..6e65aef76d70 100644
--- a/pkgs/development/python-modules/pydaikin/default.nix
+++ b/pkgs/development/python-modules/pydaikin/default.nix
@@ -15,14 +15,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pydaikin";
-  version = "2.23.0";
+  version = "2.24.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "fredrike";
     repo = "pydaikin";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-rVuH8uG90FeeBsXPbPgszF6A1U0UBavExDQryWeAgGY=";
+    hash = "sha256-EXnC6btIo4GF+A7/VpHT9qeIlt5YAxfRebfrNN37Dh0=";
   };
 
   __darwinAllowLocalNetworking = true;
