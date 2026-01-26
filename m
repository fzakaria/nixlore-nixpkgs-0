From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.fastmcp: relax pydocket dep
Date: Mon, 26 Jan 2026 10:25:42 +0000
Message-ID: <483934.patch.c686c15e53c7@nixpkgs.nixlore.dev>
In-Reply-To: <483934@nixpkgs.nixlore.dev>
References: <483934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483934/commits/c686c15e53c7120f09d8e6810d1f0da980617ebe
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/fastmcp/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/fastmcp/default.nix b/pkgs/development/python-modules/fastmcp/default.nix
index 558352355dd8..f3a292c64042 100644
--- a/pkgs/development/python-modules/fastmcp/default.nix
+++ b/pkgs/development/python-modules/fastmcp/default.nix
@@ -60,6 +60,9 @@ buildPythonPackage (finalAttrs: {
     uv-dynamic-versioning
   ];
 
+  pythonRelaxDeps = [
+    "pydocket"
+  ];
   dependencies = [
     authlib
     cyclopts
