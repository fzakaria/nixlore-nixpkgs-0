From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.junit2html: 31.1.3 -> 31.1.4
Date: Thu, 18 Jun 2026 20:12:40 +0000
Message-ID: <533088.patch.bb7ea6fc0a9f@nixpkgs.nixlore.dev>
In-Reply-To: <533088@nixpkgs.nixlore.dev>
References: <533088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533088/commits/bb7ea6fc0a9f7a3fa448c3b23c1b5bd2a5ef1305
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/junit2html/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/junit2html/default.nix b/pkgs/development/python-modules/junit2html/default.nix
index d5074293dfb6..2471fac4c284 100644
--- a/pkgs/development/python-modules/junit2html/default.nix
+++ b/pkgs/development/python-modules/junit2html/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "junit2html";
-  version = "31.1.3";
+  version = "31.1.4";
   pyproject = true;
 
   src = fetchFromGitLab {
     owner = "inorton";
     repo = "junit2html";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-TF+ifAFPn3PQwYQFruP++bWo6/6J8LEmDJYXDYSwcq0=";
+    hash = "sha256-GUlRGv4+tRslrvSWvb3Fe5DcMFeYgL7HCyAHzrksJeQ=";
   };
 
   build-system = [ setuptools ];
