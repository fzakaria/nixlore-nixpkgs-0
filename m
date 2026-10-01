From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] minimax-mcp: 0-unstable-2026-03-19 -> 0-unstable-2026-08-20
Date: Thu, 01 Oct 2026 01:00:50 +0000
Message-ID: <568836.patch.531c49e8f1d8@nixpkgs.nixlore.dev>
In-Reply-To: <568836@nixpkgs.nixlore.dev>
References: <568836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568836/commits/531c49e8f1d821dfb536e4fab2f750f7d4ab15f0
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Anish Pallati <i@anish.land>
---
 pkgs/by-name/mi/minimax-mcp/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/mi/minimax-mcp/package.nix b/pkgs/by-name/mi/minimax-mcp/package.nix
index 082cb010077d..593ec5929327 100644
--- a/pkgs/by-name/mi/minimax-mcp/package.nix
+++ b/pkgs/by-name/mi/minimax-mcp/package.nix
@@ -6,20 +6,20 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "minimax-mcp";
-  version = "0-unstable-2026-03-19";
+  version = "0-unstable-2026-08-20";
 
   src = fetchFromGitHub {
     owner = "MiniMax-AI";
     repo = "MiniMax-MCP";
-    rev = "1a53cf1";
-    hash = "sha256-pi9QMEdgJ5HYn7MNulsQ3kn93OtBGad8Ehojc8apAEs=";
+    rev = "0856b9aef8a9d676bb63bdd6b6426d7b640a3b7a";
+    hash = "sha256-5s6pax4dJLec2NlQ4Q/aS4+auScdioFbwxstXtOHXUc=";
   };
 
   pyproject = true;
   build-system = [ python3Packages.setuptools ];
 
   dependencies = with python3Packages; [
-    mcp
+    mcp_2
     fastapi
     uvicorn
     python-dotenv
