From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.ttconv: 1.2.2 -> 1.2.3
Date: Tue, 08 Sep 2026 00:19:53 +0000
Message-ID: <561097.patch.1ab04953265f@nixpkgs.nixlore.dev>
In-Reply-To: <561097@nixpkgs.nixlore.dev>
References: <561097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561097/commits/1ab04953265fcb385947c58cf4084e7e4bb34e73
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ttconv/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/ttconv/default.nix b/pkgs/development/python-modules/ttconv/default.nix
index e0de4133406c..ea7ab76ced6b 100644
--- a/pkgs/development/python-modules/ttconv/default.nix
+++ b/pkgs/development/python-modules/ttconv/default.nix
@@ -6,14 +6,14 @@
 }:
 buildPythonPackage (finalAttrs: {
   pname = "ttconv";
-  version = "1.2.2";
+  version = "1.2.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "sandflow";
     repo = "ttconv";
     tag = finalAttrs.version;
-    hash = "sha256-2kBEkDX612+H6W0BdtlDScgsgXl/sHRi+jo1vDxTJ7k=";
+    hash = "sha256-UtZeTk305r08LnDet42O4MYBeEhkKSRQjiLk/7Gfx+4=";
   };
 
   build-system = [ setuptools ];
