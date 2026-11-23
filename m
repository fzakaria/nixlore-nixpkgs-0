From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.scipp: 26.9.0 -> 26.11.0
Date: Mon, 23 Nov 2026 12:03:49 +0000
Message-ID: <592092.patch.418583aac337@nixpkgs.nixlore.dev>
In-Reply-To: <592092@nixpkgs.nixlore.dev>
References: <592092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592092/commits/418583aac3377b10d3f2c2b243aa3493e7168ba0
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/scipp/Scipp/compare/26.9.0...26.11.0

Changelog: https://github.com/scipp/scipp/releases/tag/26.11.0
---
 pkgs/development/python-modules/scipp/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/scipp/default.nix b/pkgs/development/python-modules/scipp/default.nix
index fc4e10787f30..f18b981093de 100644
--- a/pkgs/development/python-modules/scipp/default.nix
+++ b/pkgs/development/python-modules/scipp/default.nix
@@ -38,14 +38,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "scipp";
-  version = "26.9.0";
+  version = "26.11.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "scipp";
     repo = "Scipp";
     tag = finalAttrs.version;
-    hash = "sha256-1u9KT6o83hn9x/WGXj26OsGJOQpMBu1G4FiDIVaGXoM=";
+    hash = "sha256-w4+EB/zldkKZ/YWGyYqxYdnwMkxJhzrut1q1U9Cokfc=";
   };
 
   env = {
