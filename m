From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.moocore: 0.2.0 -> 0.3.1
Date: Mon, 11 May 2026 18:16:28 +0000
Message-ID: <519105.patch.f616018265d9@nixpkgs.nixlore.dev>
In-Reply-To: <519105@nixpkgs.nixlore.dev>
References: <519105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519105/commits/f616018265d945934f325d24e0f3a3442fc23c0b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/moocore/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/moocore/default.nix b/pkgs/development/python-modules/moocore/default.nix
index d83f3ed3ddd8..4299c5ede83b 100644
--- a/pkgs/development/python-modules/moocore/default.nix
+++ b/pkgs/development/python-modules/moocore/default.nix
@@ -18,14 +18,15 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "moocore";
-  version = "0.2.0";
+  version = "0.3.1";
   pyproject = true;
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "multi-objective";
     repo = "moocore";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-a0UA06no7pZd+8WQIUUrB5u87T3PoPv7dldBChEh4bw=";
+    hash = "sha256-6KWDnL/efGg8ss4eARQptoTYxxdLYjeg0DgDyEpxZT8=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/python";
