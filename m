From: "jaredmontoya" <49511278+jaredmontoya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] whichllm: remove redundant prefix
Date: Fri, 12 Jun 2026 14:07:50 +0000
Message-ID: <531043.patch.eea77e100f5a@nixpkgs.nixlore.dev>
In-Reply-To: <531043@nixpkgs.nixlore.dev>
References: <531043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531043/commits/eea77e100f5a756138589dde75d60131bcc96f2d
X-GitHub-Login: jaredmontoya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 91a6a623fb567683bfd8ab7f927ec98c2da86eee)
---
 pkgs/by-name/wh/whichllm/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/wh/whichllm/package.nix b/pkgs/by-name/wh/whichllm/package.nix
index 8bdf145dd472..46649e8066db 100644
--- a/pkgs/by-name/wh/whichllm/package.nix
+++ b/pkgs/by-name/wh/whichllm/package.nix
@@ -30,7 +30,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
       rich
       typer
     ]
-    ++ python3Packages.dbgpu.optional-dependencies.fuzz;
+    ++ dbgpu.optional-dependencies.fuzz;
 
   nativeCheckInputs = with python3Packages; [ pytestCheckHook ];
 
