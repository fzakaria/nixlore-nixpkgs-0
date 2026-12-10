From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.multipart: 2.0.1 -> 2.0.2
Date: Thu, 10 Dec 2026 04:00:02 +0000
Message-ID: <600141.patch.2c3c8aa38379@nixpkgs.nixlore.dev>
In-Reply-To: <600141@nixpkgs.nixlore.dev>
References: <600141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600141/commits/2c3c8aa383790bfc282a08ea2ce33675b2060e37
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261210040002.-NnRbvnWTfxjItfFimp6eLGyWSCLKg6BSaKq05Wj8zY@z>

Diff: https://github.com/defnull/multipart/compare/v2.0.1...v2.0.2

Changelog: https://github.com/defnull/multipart/releases/tag/v2.0.2
---
 pkgs/development/python-modules/multipart/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/multipart/default.nix b/pkgs/development/python-modules/multipart/default.nix
index 691fbf5b4687..ac92e3030eff 100644
--- a/pkgs/development/python-modules/multipart/default.nix
+++ b/pkgs/development/python-modules/multipart/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "multipart";
-  version = "2.0.1";
+  version = "2.0.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "defnull";
     repo = "multipart";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Klo2HaIBo3xrCzQT2BxVpRCdaaKqCT1vtITMPABE6s0=";
+    hash = "sha256-9aHAcuOTDdkK6cXg9uOhm3rvEi14hnain6F3crEv6JM=";
   };
 
   build-system = [ flit-core ];
