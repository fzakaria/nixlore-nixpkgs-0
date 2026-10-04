From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.wiim: 0.1.8 -> 0.1.9
Date: Sun, 04 Oct 2026 20:55:22 +0000
Message-ID: <570284.patch.d195cffed3bb@nixpkgs.nixlore.dev>
In-Reply-To: <570284@nixpkgs.nixlore.dev>
References: <570284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570284/commits/d195cffed3bbb59028640099d827605168362fb7
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Linkplay2020/wiim/compare/v0.1.8...v0.1.9

Changelog: https://github.com/Linkplay2020/wiim/releases/tag/v0.1.9
---
 pkgs/development/python-modules/wiim/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/wiim/default.nix b/pkgs/development/python-modules/wiim/default.nix
index d583586f7204..b221055132b4 100644
--- a/pkgs/development/python-modules/wiim/default.nix
+++ b/pkgs/development/python-modules/wiim/default.nix
@@ -12,14 +12,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "wiim";
-  version = "0.1.8";
+  version = "0.1.9";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Linkplay2020";
     repo = "wiim";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-zmlObtCbUNjr42qY5pe6cygSgwzSXOFs9s+OhCZFQxI=";
+    hash = "sha256-vu6Cn3wlLfHCTegAEs4shuezYCTTMFb4zla43OH7y6o=";
   };
 
   build-system = [ setuptools ];
