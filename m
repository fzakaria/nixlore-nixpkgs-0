From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mcp-server-fetch: 2026.8.18 -> 2026.8.31
Date: Tue, 01 Sep 2026 08:19:11 +0000
Message-ID: <558715.patch.1ba8a12b8db4@nixpkgs.nixlore.dev>
In-Reply-To: <558715@nixpkgs.nixlore.dev>
References: <558715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558715/commits/1ba8a12b8db4ba9978a7de6e73ba7666d109db7c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mc/mcp-server-fetch/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/mc/mcp-server-fetch/package.nix b/pkgs/by-name/mc/mcp-server-fetch/package.nix
index 338b1b50aa9d..47cc324169d0 100644
--- a/pkgs/by-name/mc/mcp-server-fetch/package.nix
+++ b/pkgs/by-name/mc/mcp-server-fetch/package.nix
@@ -6,7 +6,7 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "mcp-server-fetch";
-  version = "2026.8.18";
+  version = "2026.8.31";
   pyproject = true;
 
   src = fetchFromGitHub {
