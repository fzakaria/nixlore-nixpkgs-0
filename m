From: "Graham Bennett" <graham@grahambennett.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Update pkgs/by-name/cl/claude-code-router/package.nix
Date: Mon, 25 Aug 2025 19:14:57 +0000
Message-ID: <436853.patch.8ad817c7c256@nixpkgs.nixlore.dev>
In-Reply-To: <436853@nixpkgs.nixlore.dev>
References: <436853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436853/commits/8ad817c7c256c98d7c6f9c61d6f6a516a4c66199
X-GitHub-Login: graham33
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: qzylinra <225773816+qzylinra@users.noreply.github.com>
---
 pkgs/by-name/cl/claude-code-router/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/cl/claude-code-router/package.nix b/pkgs/by-name/cl/claude-code-router/package.nix
index 0dfd72f4282a..8de8d9d4e3e1 100644
--- a/pkgs/by-name/cl/claude-code-router/package.nix
+++ b/pkgs/by-name/cl/claude-code-router/package.nix
@@ -53,7 +53,7 @@ buildNpmPackage rec {
   '';
 
   meta = {
-    description = "A powerful tool to route Claude Code requests to different models and customize any request.";
+    description = "Route Claude Code requests to different models and customize any request";
     homepage = "https://github.com/musistudio/claude-code-router";
     downloadPage = "https://www.npmjs.com/package/@musistudio/claude-code-router";
     license = lib.licenses.mit;
