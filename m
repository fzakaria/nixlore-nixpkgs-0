From: "liberodark" <liberodark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] tt-smi: relax pyluwen
Date: Sun, 04 Oct 2026 07:50:47 +0000
Message-ID: <570088.patch.1beb2391f346@nixpkgs.nixlore.dev>
In-Reply-To: <570088@nixpkgs.nixlore.dev>
References: <570088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570088/commits/1beb2391f346396e79ee70cb28cac608e2eb4c00
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tt/tt-smi/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/tt/tt-smi/package.nix b/pkgs/by-name/tt/tt-smi/package.nix
index 69e4e2d652da..98a7de43b4ce 100644
--- a/pkgs/by-name/tt/tt-smi/package.nix
+++ b/pkgs/by-name/tt/tt-smi/package.nix
@@ -36,7 +36,10 @@ python3Packages.buildPythonApplication (finalAttrs: {
     tt-umd
   ];
 
-  pythonRelaxDeps = [ "tt-umd" ];
+  pythonRelaxDeps = [
+    "tt-umd"
+    "pyluwen"
+  ];
 
   nativeCheckInputs = [ versionCheckHook ];
 
