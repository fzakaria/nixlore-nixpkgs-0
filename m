From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] codecov-cli: unpin test-results-parser
Date: Mon, 17 Nov 2025 06:05:57 +0000
Message-ID: <462484.patch.f3771a3d1b89@nixpkgs.nixlore.dev>
In-Reply-To: <462484@nixpkgs.nixlore.dev>
References: <462484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462484/commits/f3771a3d1b896f4c46ca689191d5db697b4f3f31
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/codecov-cli/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/co/codecov-cli/package.nix b/pkgs/by-name/co/codecov-cli/package.nix
index 3fe49668b9e9..9359c5f8734c 100644
--- a/pkgs/by-name/co/codecov-cli/package.nix
+++ b/pkgs/by-name/co/codecov-cli/package.nix
@@ -28,6 +28,7 @@ python3Packages.buildPythonApplication rec {
   pythonRelaxDeps = [
     "httpx"
     "responses"
+    "test-results-parser"
     "tree-sitter"
   ];
 
