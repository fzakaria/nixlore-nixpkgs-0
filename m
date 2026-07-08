From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] mcp-server-fetch: 2026.6.16 -> 2026.7.4
Date: Wed, 08 Jul 2026 10:31:23 +0000
Message-ID: <539545.patch.d93c50f9a681@nixpkgs.nixlore.dev>
In-Reply-To: <539545@nixpkgs.nixlore.dev>
References: <539545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539545/commits/d93c50f9a681a272d6b0f8999e46ed26154d9ebb
X-GitHub-Login: Holiu618
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mc/mcp-server-fetch/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/mc/mcp-server-fetch/package.nix b/pkgs/by-name/mc/mcp-server-fetch/package.nix
index bb6b29766de1..e086399f3b6d 100644
--- a/pkgs/by-name/mc/mcp-server-fetch/package.nix
+++ b/pkgs/by-name/mc/mcp-server-fetch/package.nix
@@ -6,7 +6,7 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "mcp-server-fetch";
-  version = "2026.6.16";
+  version = "2026.7.4";
   pyproject = true;
 
   src = fetchFromGitHub {
