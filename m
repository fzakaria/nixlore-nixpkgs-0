From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/59] mcp-clickhouse: remove redundant __structuredAttrs
Date: Sun, 08 Nov 2026 00:22:15 +0000
Message-ID: <584769.patch.ebf713fe871a@nixpkgs.nixlore.dev>
In-Reply-To: <584769@nixpkgs.nixlore.dev>
References: <584769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584769/commits/ebf713fe871abb483f70f6b77c3f4aca16f0f15d
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mc/mcp-clickhouse/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/mc/mcp-clickhouse/package.nix b/pkgs/by-name/mc/mcp-clickhouse/package.nix
index d58a76f43fbc..ca11e253e578 100644
--- a/pkgs/by-name/mc/mcp-clickhouse/package.nix
+++ b/pkgs/by-name/mc/mcp-clickhouse/package.nix
@@ -19,8 +19,6 @@ pythonPackages.buildPythonApplication (finalAttrs: {
   version = "0.6.0";
   pyproject = true;
 
-  __structuredAttrs = true;
-
   src = fetchFromGitHub {
     owner = "ClickHouse";
     repo = "mcp-clickhouse";
