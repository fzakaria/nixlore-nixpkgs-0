From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mcp-server-fetch: 2026.6.3 -> 2026.6.16
Date: Sun, 21 Jun 2026 06:15:37 +0000
Message-ID: <533831.patch.ea1c0a6ff5ce@nixpkgs.nixlore.dev>
In-Reply-To: <533831@nixpkgs.nixlore.dev>
References: <533831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533831/commits/ea1c0a6ff5ce08eca20a8526e47af346d6ed042f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mc/mcp-server-fetch/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/mc/mcp-server-fetch/package.nix b/pkgs/by-name/mc/mcp-server-fetch/package.nix
index 5ef4c68b2bbe..bb6b29766de1 100644
--- a/pkgs/by-name/mc/mcp-server-fetch/package.nix
+++ b/pkgs/by-name/mc/mcp-server-fetch/package.nix
@@ -6,7 +6,7 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "mcp-server-fetch";
-  version = "2026.6.3";
+  version = "2026.6.16";
   pyproject = true;
 
   src = fetchFromGitHub {
