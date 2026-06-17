From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 082/100] python3Packages.gradio.sans-reverse-dependencies: don't check metadata
Date: Wed, 17 Jun 2026 20:52:39 +0000
Message-ID: <532778.patch.1f07ef191f4d@nixpkgs.nixlore.dev>
In-Reply-To: <532778@nixpkgs.nixlore.dev>
References: <532778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532778/commits/1f07ef191f4d0dae5c655e71c5c7e1abe6c68e70
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/gradio/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/gradio/default.nix b/pkgs/development/python-modules/gradio/default.nix
index 073163aa7a8b..a15ce768d8d5 100644
--- a/pkgs/development/python-modules/gradio/default.nix
+++ b/pkgs/development/python-modules/gradio/default.nix
@@ -439,6 +439,7 @@ buildPythonPackage (finalAttrs: {
             shopt -u globstar
           '';
           pythonImportsCheck = null;
+          dontCheckPythonMetadata = true;
           dontCheckRuntimeDeps = true;
         });
 
