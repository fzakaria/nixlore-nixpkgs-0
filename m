From: "Alexander Sieg" <alex@xanderio.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.apache-beam: relax pillow
Date: Wed, 04 Nov 2026 11:55:29 +0000
Message-ID: <583164.patch.8e5393eb35c9@nixpkgs.nixlore.dev>
In-Reply-To: <583164@nixpkgs.nixlore.dev>
References: <583164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583164/commits/8e5393eb35c9705abbb8f460f371d4daddd02151
X-GitHub-Login: blitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 657c9e17f3090ab92ba10fc0fc9d18e8646dc2ea)
---
 pkgs/development/python-modules/apache-beam/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/apache-beam/default.nix b/pkgs/development/python-modules/apache-beam/default.nix
index d76083747d1c..98cae1f5fd82 100644
--- a/pkgs/development/python-modules/apache-beam/default.nix
+++ b/pkgs/development/python-modules/apache-beam/default.nix
@@ -95,6 +95,7 @@ buildPythonPackage (finalAttrs: {
     "objsize"
     "protobuf"
     "pyarrow"
+    "pillow" # remove after 2.78.0 update
   ];
 
   build-system = [
