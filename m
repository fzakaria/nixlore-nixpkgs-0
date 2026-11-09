From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pydaikin: 2.22.1 -> 2.23.0
Date: Mon, 09 Nov 2026 09:27:14 +0000
Message-ID: <585325.patch.a92ae9d124fb@nixpkgs.nixlore.dev>
In-Reply-To: <585325@nixpkgs.nixlore.dev>
References: <585325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585325/commits/a92ae9d124fbae96c70acf2b4067e5202914b8df
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/fredrike/pydaikin/compare/v2.22.1...v2.23.0

Changelog: https://github.com/fredrike/pydaikin/releases/tag/v2.23.0
---
 pkgs/development/python-modules/pydaikin/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pydaikin/default.nix b/pkgs/development/python-modules/pydaikin/default.nix
index ab2c5e801658..46c3ac0fc691 100644
--- a/pkgs/development/python-modules/pydaikin/default.nix
+++ b/pkgs/development/python-modules/pydaikin/default.nix
@@ -15,14 +15,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pydaikin";
-  version = "2.22.1";
+  version = "2.23.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "fredrike";
     repo = "pydaikin";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-UWAsoVraTXln2juc0Ypn8WezWirF4/n2GaV1PQ/6hM4=";
+    hash = "sha256-rVuH8uG90FeeBsXPbPgszF6A1U0UBavExDQryWeAgGY=";
   };
 
   __darwinAllowLocalNetworking = true;
