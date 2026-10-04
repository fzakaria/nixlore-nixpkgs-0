From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.opower: 0.22.1 -> 0.22.2
Date: Sun, 04 Oct 2026 15:58:29 +0000
Message-ID: <570207.patch.e5e43b75431d@nixpkgs.nixlore.dev>
In-Reply-To: <570207@nixpkgs.nixlore.dev>
References: <570207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570207/commits/e5e43b75431d176aa3e4313a8dada310833f0384
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/tronikos/opower/compare/v0.22.1...v0.22.2

Changelog: https://github.com/tronikos/opower/releases/tag/v0.22.2
---
 pkgs/development/python-modules/opower/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/opower/default.nix b/pkgs/development/python-modules/opower/default.nix
index aab506749662..906da3c45afe 100644
--- a/pkgs/development/python-modules/opower/default.nix
+++ b/pkgs/development/python-modules/opower/default.nix
@@ -15,14 +15,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "opower";
-  version = "0.22.1";
+  version = "0.22.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "tronikos";
     repo = "opower";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-lBsUB0gRcAScfJ3j/cVlYI5bmDnTacvtubz07w1qRbY=";
+    hash = "sha256-JqCKQSMzrShQkpkeNROm9oRVw4xuAZ83YmBSn6Nb00I=";
   };
 
   build-system = [ setuptools ];
