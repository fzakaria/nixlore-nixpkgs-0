From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pymitsubishi: 0.6.0 -> 0.6.1
Date: Thu, 17 Sep 2026 17:46:15 +0000
Message-ID: <564298.patch.7c48cfe4fdee@nixpkgs.nixlore.dev>
In-Reply-To: <564298@nixpkgs.nixlore.dev>
References: <564298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564298/commits/7c48cfe4fdee1de49d31e4b7b9eb7f9d9f8adcd3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pymitsubishi/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pymitsubishi/default.nix b/pkgs/development/python-modules/pymitsubishi/default.nix
index 8c886bd82b31..a5039a1b9235 100644
--- a/pkgs/development/python-modules/pymitsubishi/default.nix
+++ b/pkgs/development/python-modules/pymitsubishi/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pymitsubishi";
-  version = "0.6.0";
+  version = "0.6.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pymitsubishi";
     repo = "pymitsubishi";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-2lw12ElOhx+Sdjnh1P+p+L87e8kWLlYQDr7bHqaatS4=";
+    hash = "sha256-qlzxifZXH9bc5Lwxk96mdc8v8WLCmr+4qWjIXQdGd+g=";
   };
 
   postPatch = ''
