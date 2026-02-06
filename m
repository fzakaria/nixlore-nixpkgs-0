From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 088/100] music-assistant: relax aiofiles constraint
Date: Fri, 06 Feb 2026 16:14:11 +0000
Message-ID: <487673.patch.2eed06321c2c@nixpkgs.nixlore.dev>
In-Reply-To: <487673@nixpkgs.nixlore.dev>
References: <487673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487673/commits/2eed06321c2c8f5660fd30e1efad63eae965486f
X-GitHub-Login: sinrohit-desco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mu/music-assistant/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/mu/music-assistant/package.nix b/pkgs/by-name/mu/music-assistant/package.nix
index fe7ab9c868bb..e290e2a32801 100644
--- a/pkgs/by-name/mu/music-assistant/package.nix
+++ b/pkgs/by-name/mu/music-assistant/package.nix
@@ -99,6 +99,7 @@ python.pkgs.buildPythonApplication rec {
   ];
 
   pythonRelaxDeps = [
+    "aiofiles"
     "aiohttp"
     "aiosqlite"
     "aiovban" # PyPi and GitHub versioning is out of sync
