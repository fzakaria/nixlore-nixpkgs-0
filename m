From: "magicquark" <198001825+magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pyradio: 0.9.3.11.25 -> 0.9.3.11.27
Date: Sun, 08 Feb 2026 03:03:17 +0000
Message-ID: <488190.patch.bfd63a7d4ca3@nixpkgs.nixlore.dev>
In-Reply-To: <488190@nixpkgs.nixlore.dev>
References: <488190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488190/commits/bfd63a7d4ca3cd02e158251e8b38ce7362960a39
X-GitHub-Login: magicquark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/coderholic/pyradio/compare/0.9.3.11.25...0.9.3.11.27

Changelog:
- https://github.com/coderholic/pyradio/releases/tag/0.9.3.11.26
- https://github.com/coderholic/pyradio/releases/tag/0.9.3.11.27
---
 pkgs/by-name/py/pyradio/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/py/pyradio/package.nix b/pkgs/by-name/py/pyradio/package.nix
index 6e38a7b68d38..efa30d77540e 100644
--- a/pkgs/by-name/py/pyradio/package.nix
+++ b/pkgs/by-name/py/pyradio/package.nix
@@ -7,14 +7,14 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "pyradio";
-  version = "0.9.3.11.25";
+  version = "0.9.3.11.27";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "coderholic";
     repo = "pyradio";
     tag = finalAttrs.version;
-    hash = "sha256-+0anoFhbADIMAMBQUqDfI7liui+7sDgUtG9+ZwFg+nI=";
+    hash = "sha256-0NcVjXkGhWYqgllEsbV+I8RzDgPn8CTPkRWRPUsmw0M=";
   };
 
   nativeBuildInputs = [
