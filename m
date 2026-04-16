From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.waterfurnace: 1.6.4 -> 1.6.5
Date: Thu, 16 Apr 2026 15:24:07 +0000
Message-ID: <510629.patch.ad60c2d41d51@nixpkgs.nixlore.dev>
In-Reply-To: <510629@nixpkgs.nixlore.dev>
References: <510629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510629/commits/ad60c2d41d51ae0a7f9ad77840e36de2d8b14b7e
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/sdague/waterfurnace/compare/v1.6.4...v1.6.5

Changelog: https://github.com/sdague/waterfurnace/blob/v1.6.5/HISTORY.rst
---
 pkgs/development/python-modules/waterfurnace/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/waterfurnace/default.nix b/pkgs/development/python-modules/waterfurnace/default.nix
index 8e07a8ecbd30..7a91baa2a20b 100644
--- a/pkgs/development/python-modules/waterfurnace/default.nix
+++ b/pkgs/development/python-modules/waterfurnace/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "waterfurnace";
-  version = "1.6.4";
+  version = "1.6.5";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "sdague";
     repo = "waterfurnace";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Eh9jmq4VWSDFjU4aFppuJmd1ym8ZAC1/CdSe0iq6ds0=";
+    hash = "sha256-cPYFa3/0IoCiVfJqCtfUbaVrd3cyOMpZbPEuviHLz6c=";
   };
 
   build-system = [ setuptools ];
