From: "magicquark" <198001825+magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 044/100] pyradio: 0.9.3.11.25 -> 0.9.3.11.27
Date: Wed, 04 Feb 2026 01:06:43 +0000
Message-ID: <486788.patch.e5d946319bcf@nixpkgs.nixlore.dev>
In-Reply-To: <486788@nixpkgs.nixlore.dev>
References: <486788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486788/commits/e5d946319bcf675d423615ea1e5b3d88af02c590
X-GitHub-Login: timblaktu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: coderholic/pyradio@0.9.3.11.25...0.9.3.11.27

Changelog:
- https://github.com/coderholic/pyradio/releases/tag/0.9.3.11.26
- https://github.com/coderholic/pyradio/releases/tag/0.9.3.11.27

(cherry picked from commit bfd63a7d4ca3cd02e158251e8b38ce7362960a39)
---
 pkgs/by-name/py/pyradio/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/py/pyradio/package.nix b/pkgs/by-name/py/pyradio/package.nix
index 1336a849cd8c..b75b44a741b5 100644
--- a/pkgs/by-name/py/pyradio/package.nix
+++ b/pkgs/by-name/py/pyradio/package.nix
@@ -7,14 +7,14 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "pyradio";
-  version = "0.9.3.11.25";
+  version = "0.9.3.11.27";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "coderholic";
     repo = "pyradio";
     tag = version;
-    hash = "sha256-+0anoFhbADIMAMBQUqDfI7liui+7sDgUtG9+ZwFg+nI=";
+    hash = "sha256-0NcVjXkGhWYqgllEsbV+I8RzDgPn8CTPkRWRPUsmw0M=";
   };
 
   nativeBuildInputs = [
