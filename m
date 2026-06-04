From: "jaredmontoya" <49511278+jaredmontoya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] whichllm: remove redundant prefix
Date: Thu, 04 Jun 2026 00:50:19 +0000
Message-ID: <527806.patch.91a6a623fb56@nixpkgs.nixlore.dev>
In-Reply-To: <527806@nixpkgs.nixlore.dev>
References: <527806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527806/commits/91a6a623fb567683bfd8ab7f927ec98c2da86eee
X-GitHub-Login: jaredmontoya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wh/whichllm/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/wh/whichllm/package.nix b/pkgs/by-name/wh/whichllm/package.nix
index 47677f3102df..79fd5f198c5c 100644
--- a/pkgs/by-name/wh/whichllm/package.nix
+++ b/pkgs/by-name/wh/whichllm/package.nix
@@ -30,7 +30,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
       rich
       typer
     ]
-    ++ python3Packages.dbgpu.optional-dependencies.fuzz;
+    ++ dbgpu.optional-dependencies.fuzz;
 
   nativeCheckInputs = with python3Packages; [ pytestCheckHook ];
 
