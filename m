From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] sploitscan: 0.14.1 -> 0.14.3
Date: Sat, 14 Nov 2026 10:01:43 +0000
Message-ID: <588052.patch.52349d30bad8@nixpkgs.nixlore.dev>
In-Reply-To: <588052@nixpkgs.nixlore.dev>
References: <588052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588052/commits/52349d30bad8300a8898c694c5e7aa0d0ce6bd77
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/xaitax/SploitScan/compare/v0.14.1...v0.14.3

Changelog: https://github.com/xaitax/SploitScan/releases/tag/v.0.14.3
---
 pkgs/by-name/sp/sploitscan/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sp/sploitscan/package.nix b/pkgs/by-name/sp/sploitscan/package.nix
index 1b5700adbaa7..6b275985dc3c 100644
--- a/pkgs/by-name/sp/sploitscan/package.nix
+++ b/pkgs/by-name/sp/sploitscan/package.nix
@@ -6,14 +6,14 @@
 
 python3.pkgs.buildPythonApplication (finalAttrs: {
   pname = "sploitscan";
-  version = "0.14.1";
+  version = "0.14.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "xaitax";
     repo = "SploitScan";
-    tag = "v.${finalAttrs.version}";
-    hash = "sha256-TVxwgYUyFF+W1rMzGffii/vBo3GXCNO5SxuVcYyUgxA=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-n7KQ0I3eTIbXGP2uLix7lG4IAzlAShsFzlBoaQduoC4=";
   };
 
   pythonRelaxDeps = true;
