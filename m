From: "Graham Bennett" <graham@grahambennett.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Update pkgs/by-name/cl/claude-code-router/package.nix
Date: Mon, 25 Aug 2025 19:14:58 +0000
Message-ID: <436853.patch.03d1bf8a8fd7@nixpkgs.nixlore.dev>
In-Reply-To: <436853@nixpkgs.nixlore.dev>
References: <436853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436853/commits/03d1bf8a8fd7a64aff4f1168dec2b7806c8ec6e6
X-GitHub-Login: graham33
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: qzylinra <225773816+qzylinra@users.noreply.github.com>
---
 pkgs/by-name/cl/claude-code-router/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/cl/claude-code-router/package.nix b/pkgs/by-name/cl/claude-code-router/package.nix
index 8de8d9d4e3e1..c67a6dadc043 100644
--- a/pkgs/by-name/cl/claude-code-router/package.nix
+++ b/pkgs/by-name/cl/claude-code-router/package.nix
@@ -20,7 +20,7 @@ let
     inherit version;
     inherit src;
 
-    sourceRoot = "source/ui"; # Point to the ui subdirectory
+    sourceRoot = "${src.name}/ui"; # Point to the ui subdirectory
 
     npmDepsHash = "sha256-csEQdnbPcWtBxBu8Jv1bL1ArcZ3ikw0kZ+RdRnEEihs=";
 
