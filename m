From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mcp-server-fetch: 2026.1.26-unstable-2026-05-17 -> 2026.1.26
Date: Mon, 20 Apr 2026 22:05:58 +0000
Message-ID: <511892.patch.35a35f7b5475@nixpkgs.nixlore.dev>
In-Reply-To: <511892@nixpkgs.nixlore.dev>
References: <511892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511892/commits/35a35f7b5475da3225b93784f556029e707a1c32
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mc/mcp-server-fetch/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/mc/mcp-server-fetch/package.nix b/pkgs/by-name/mc/mcp-server-fetch/package.nix
index 4030c46e1118..c1fc91b47e5c 100644
--- a/pkgs/by-name/mc/mcp-server-fetch/package.nix
+++ b/pkgs/by-name/mc/mcp-server-fetch/package.nix
@@ -6,7 +6,7 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "mcp-server-fetch";
-  version = "2026.1.26-unstable-2026-05-17";
+  version = "2026.1.26";
   pyproject = true;
 
   src = fetchFromGitHub {
