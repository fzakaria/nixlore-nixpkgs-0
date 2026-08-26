From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.reolink-aio: 0.21.9 -> 0.21.13
Date: Wed, 26 Aug 2026 14:07:08 +0000
Message-ID: <556741.patch.d0c571f515b4@nixpkgs.nixlore.dev>
In-Reply-To: <556741@nixpkgs.nixlore.dev>
References: <556741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556741/commits/d0c571f515b4b9e2dff45f083fbd4afb0a959c09
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/starkillerOG/reolink_aio/compare/0.21.9...0.21.13

Changelog: https://github.com/starkillerOG/reolink_aio/releases/tag/0.21.13
---
 pkgs/development/python-modules/reolink-aio/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/reolink-aio/default.nix b/pkgs/development/python-modules/reolink-aio/default.nix
index 1d893e2cfa66..a96d433e803f 100644
--- a/pkgs/development/python-modules/reolink-aio/default.nix
+++ b/pkgs/development/python-modules/reolink-aio/default.nix
@@ -12,14 +12,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "reolink-aio";
-  version = "0.21.9";
+  version = "0.21.13";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "starkillerOG";
     repo = "reolink_aio";
     tag = finalAttrs.version;
-    hash = "sha256-t1mmmHhh5J9i28ISVbZp8PbRQTXv8YUcAVl6ZtSCF1o=";
+    hash = "sha256-YnzP4ArMoyMaaAI90Hz5wEKHcTLY3ER/Ar4u4MJ2gFc=";
   };
 
   build-system = [ setuptools ];
