From: "Fabian Affolter" <fabian@affolter-engineering.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] baddns: 1.10.185 -> 1.11.236
Date: Tue, 30 Sep 2025 16:24:36 +0000
Message-ID: <447523.patch.2130bc002cdd@nixpkgs.nixlore.dev>
In-Reply-To: <447523@nixpkgs.nixlore.dev>
References: <447523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447523/commits/2130bc002cdd6042fb6311df404bb370dbef2a6b
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/blacklanternsecurity/baddns/compare/1.10.185...1.11.236

Changelog: https://github.com/blacklanternsecurity/baddns/releases/tag/1.11.236
---
 pkgs/by-name/ba/baddns/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ba/baddns/package.nix b/pkgs/by-name/ba/baddns/package.nix
index 65397f4b1e31..2aafc6a8c684 100644
--- a/pkgs/by-name/ba/baddns/package.nix
+++ b/pkgs/by-name/ba/baddns/package.nix
@@ -7,14 +7,14 @@
 
 python3.pkgs.buildPythonApplication rec {
   pname = "baddns";
-  version = "1.10.185";
+  version = "1.11.236";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "blacklanternsecurity";
     repo = "baddns";
     tag = version;
-    hash = "sha256-pstfEpcEk0k5T/Os9pEyxTQ62MTW/XFQPOwY/OyHHwY=";
+    hash = "sha256-GaUZ3WLIxACsdSe262Ie1R1m8K/5X2ILGs6PWm/poUI=";
   };
 
   pythonRelaxDeps = true;
