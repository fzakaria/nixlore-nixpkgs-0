From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 086/100] mcp-reva: remove redundant __structuredAttrs
Date: Thu, 08 Oct 2026 20:47:46 +0000
Message-ID: <571869.patch.3e15d01fee79@nixpkgs.nixlore.dev>
In-Reply-To: <571869@nixpkgs.nixlore.dev>
References: <571869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571869/commits/3e15d01fee79795c72c83b06b29ce0c25bfe9ee6
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mc/mcp-reva/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/mc/mcp-reva/package.nix b/pkgs/by-name/mc/mcp-reva/package.nix
index c4d5d2a3c5e1..e50b0799860b 100644
--- a/pkgs/by-name/mc/mcp-reva/package.nix
+++ b/pkgs/by-name/mc/mcp-reva/package.nix
@@ -9,8 +9,6 @@ python3Packages.buildPythonApplication (finalAttrs: {
   version = "7.3.1";
   pyproject = true;
 
-  __structuredAttrs = true;
-
   src = fetchFromGitHub {
     owner = "cyberkaida";
     repo = "reverse-engineering-assistant";
