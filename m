From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.plyfile: 1.1.4 -> 1.1.5
Date: Mon, 03 Aug 2026 14:17:30 +0000
Message-ID: <548835.patch.778d59bd168a@nixpkgs.nixlore.dev>
In-Reply-To: <548835@nixpkgs.nixlore.dev>
References: <548835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548835/commits/778d59bd168a1a1dcbc0ce48ff5244ae6c52403e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/plyfile/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/plyfile/default.nix b/pkgs/development/python-modules/plyfile/default.nix
index 798f88e6fb3f..a648e5bdc793 100644
--- a/pkgs/development/python-modules/plyfile/default.nix
+++ b/pkgs/development/python-modules/plyfile/default.nix
@@ -14,14 +14,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "plyfile";
-  version = "1.1.4";
+  version = "1.1.5";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "dranjan";
     repo = "python-plyfile";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-uV5gwRb3LKPF+pPQt/m85mwgVGTaEwusJZVUbmxQrJg=";
+    hash = "sha256-eyVw2QSNAa0c3b4NFKLDRH57H+YbuSOw8WdwO1afAeo=";
   };
 
   build-system = [ pdm-backend ];
