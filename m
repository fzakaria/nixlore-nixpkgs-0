From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] minimax-coding-plan-mcp: 0-unstable-2026-02-10 -> 0-unstable-2026-08-20
Date: Thu, 01 Oct 2026 01:00:52 +0000
Message-ID: <568837.patch.32d10908b815@nixpkgs.nixlore.dev>
In-Reply-To: <568837@nixpkgs.nixlore.dev>
References: <568837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568837/commits/32d10908b8158f68cf5f4b9bf69afee4077521a4
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Anish Pallati <i@anish.land>
---
 pkgs/by-name/mi/minimax-coding-plan-mcp/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/mi/minimax-coding-plan-mcp/package.nix b/pkgs/by-name/mi/minimax-coding-plan-mcp/package.nix
index af9717ff4a3f..0f8e7284ac37 100644
--- a/pkgs/by-name/mi/minimax-coding-plan-mcp/package.nix
+++ b/pkgs/by-name/mi/minimax-coding-plan-mcp/package.nix
@@ -6,20 +6,20 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "minimax-coding-plan-mcp";
-  version = "0-unstable-2026-02-10";
+  version = "0-unstable-2026-08-20";
 
   src = fetchFromGitHub {
     owner = "MiniMax-AI";
     repo = "MiniMax-Coding-Plan-MCP";
-    rev = "fbac3b3e56922a1249e00eebe07d9ee68f4768dc";
-    hash = "sha256-pxXeakBfn2FYAiznuJyBy58FkoV/Sx1zSYaSFDZUJX0=";
+    rev = "5dbf3494d7dac35d154958e0c1dab03910b89bbd";
+    hash = "sha256-bgaMFVqkbMXJug9q+Aj3MMt9tm/K/dZOT8rj1LtSnMg=";
   };
 
   pyproject = true;
   build-system = [ python3Packages.setuptools ];
 
   dependencies = with python3Packages; [
-    mcp
+    mcp_2
     python-dotenv
     requests
   ];
