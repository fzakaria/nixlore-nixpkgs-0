From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.langchain-chroma: 1.1.0 -> 1.2.0
Date: Mon, 30 Nov 2026 14:19:18 +0000
Message-ID: <595581.patch.b392864885ef@nixpkgs.nixlore.dev>
In-Reply-To: <595581@nixpkgs.nixlore.dev>
References: <595581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595581/commits/b392864885eff29fe39b8eb5e7dbee0d66f5dba1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/langchain-chroma/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/langchain-chroma/default.nix b/pkgs/development/python-modules/langchain-chroma/default.nix
index db2e5cdab7bf..7c8e24e93f19 100644
--- a/pkgs/development/python-modules/langchain-chroma/default.nix
+++ b/pkgs/development/python-modules/langchain-chroma/default.nix
@@ -22,14 +22,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "langchain-chroma";
-  version = "1.1.0";
+  version = "1.2.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "langchain-ai";
     repo = "langchain";
     tag = "langchain-chroma==${finalAttrs.version}";
-    hash = "sha256-WyW5QNLzbqI+kXIVCDyXLyqpShNOSk7tyBTdNoXGQZ0=";
+    hash = "sha256-JNlj8W+QYSYm3b22UcsDruzegmoaw1IEFwOsPCmFX2Y=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/libs/partners/chroma";
