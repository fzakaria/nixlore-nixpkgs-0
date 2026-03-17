From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tryton: 7.8.1 -> 7.8.4
Date: Tue, 17 Mar 2026 19:15:35 +0000
Message-ID: <500804.patch.0275f790e293@nixpkgs.nixlore.dev>
In-Reply-To: <500804@nixpkgs.nixlore.dev>
References: <500804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500804/commits/0275f790e2930b34981685f76f2fa788ebe8d6a3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tr/tryton/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/tr/tryton/package.nix b/pkgs/by-name/tr/tryton/package.nix
index e0b6791f5ae4..290a7eb47f0b 100644
--- a/pkgs/by-name/tr/tryton/package.nix
+++ b/pkgs/by-name/tr/tryton/package.nix
@@ -20,12 +20,12 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "tryton";
-  version = "7.8.1";
+  version = "7.8.4";
   pyproject = true;
 
   src = fetchPypi {
     inherit (finalAttrs) pname version;
-    hash = "sha256-X8jJ/NXbvoKJdKep78inefILaFLjJyAmRMVfdOEb0tk=";
+    hash = "sha256-IF3JGk+P4CPAwB4o2BCHPKDYNDSw7RlwKCvtsMP0zzI=";
   };
 
   build-system = [ python3Packages.setuptools ];
