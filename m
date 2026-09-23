From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.labelbox: 7.9.0 -> 7.12.0
Date: Wed, 23 Sep 2026 12:22:50 +0000
Message-ID: <566172.patch.9465d98f9171@nixpkgs.nixlore.dev>
In-Reply-To: <566172@nixpkgs.nixlore.dev>
References: <566172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566172/commits/9465d98f91717aa2413cb5f9951f69cb635ca9e8
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Labelbox/labelbox-python/compare/v7.9.0...v7.12.0

Changelog: https://github.com/Labelbox/labelbox-python/releases/tag/v7.12.0
---
 pkgs/development/python-modules/labelbox/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/labelbox/default.nix b/pkgs/development/python-modules/labelbox/default.nix
index 28d333a20bec..1eea40eb1e0e 100644
--- a/pkgs/development/python-modules/labelbox/default.nix
+++ b/pkgs/development/python-modules/labelbox/default.nix
@@ -31,14 +31,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "labelbox";
-  version = "7.9.0";
+  version = "7.12.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Labelbox";
     repo = "labelbox-python";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-6NTrac0C1rFFVk2+/Nt82p9VH1WxwYMkgVP2uqn+j2k=";
+    hash = "sha256-a3G9Jl1IfbLyI7RZY32zZTbPg8EpSZUrNy12A01Y+Qc=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/libs/labelbox";
