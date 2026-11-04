From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.drf-spectacular-sidecar: 2026.9.1 -> 2026.10.1
Date: Wed, 04 Nov 2026 16:48:54 +0000
Message-ID: <583231.patch.4d95f6627b8e@nixpkgs.nixlore.dev>
In-Reply-To: <583231@nixpkgs.nixlore.dev>
References: <583231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583231/commits/4d95f6627b8e21214a68635bcbaad96f55498fdd
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/tfranzel/drf-spectacular-sidecar/compare/2026.9.1...2026.10.1
---
 .../python-modules/drf-spectacular-sidecar/default.nix        | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/drf-spectacular-sidecar/default.nix b/pkgs/development/python-modules/drf-spectacular-sidecar/default.nix
index db103ec2fe5c..b83f240ae763 100644
--- a/pkgs/development/python-modules/drf-spectacular-sidecar/default.nix
+++ b/pkgs/development/python-modules/drf-spectacular-sidecar/default.nix
@@ -11,14 +11,14 @@ buildPythonPackage (finalAttrs: {
   # Upstream does automated monthly releases even if there are no changes at all
   # https://github.com/tfranzel/drf-spectacular-sidecar/issues/17
   # nixpkgs-update: no auto update
-  version = "2026.9.1";
+  version = "2026.10.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "tfranzel";
     repo = "drf-spectacular-sidecar";
     tag = finalAttrs.version;
-    hash = "sha256-fjrXNUR2IyMrK2ZmaxbSkjCSfoIr82x6y83OxZQFD4k=";
+    hash = "sha256-e5EQBmUmurUxmwFp4a2lRw3DBIAPyiIaETtRakZpSyY=";
   };
 
   build-system = [ setuptools ];
