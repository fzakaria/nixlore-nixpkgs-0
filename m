From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.http-sf: 1.4.0 -> 1.5.0
Date: Sat, 24 Oct 2026 19:12:11 +0000
Message-ID: <578442.patch.42c64f026400@nixpkgs.nixlore.dev>
In-Reply-To: <578442@nixpkgs.nixlore.dev>
References: <578442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578442/commits/42c64f026400cb9d787f7e7238b3b682922ffd80
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/mnot/http-sf/compare/v1.4.0...v1.5.0

Changelog: https://github.com/mnot/http-sf/releases/tag/v1.5.0
---
 pkgs/development/python-modules/http-sf/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/http-sf/default.nix b/pkgs/development/python-modules/http-sf/default.nix
index 1ceb7dcb6225..cc869c399f85 100644
--- a/pkgs/development/python-modules/http-sf/default.nix
+++ b/pkgs/development/python-modules/http-sf/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "http-sf";
-  version = "1.4.0";
+  version = "1.5.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "mnot";
     repo = "http-sf";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-d1GX2pVLoY9eT4wzwdCeJRwmP30MI3xpocZFH/WEnQ8=";
+    hash = "sha256-YH+errOwzUKY8eUsbVkdVySAshr1k8mTNhUnn31A9Mk=";
   };
 
   build-system = [ setuptools ];
