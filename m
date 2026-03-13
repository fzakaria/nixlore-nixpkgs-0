From: "FlameFlag" <github@flameflag.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] yt-dlp: 2026.03.03 -> 2026.03.13
Date: Fri, 13 Mar 2026 16:30:09 +0000
Message-ID: <499605.patch.740fcece7425@nixpkgs.nixlore.dev>
In-Reply-To: <499605@nixpkgs.nixlore.dev>
References: <499605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499605/commits/740fcece7425b45c34e5c534511851021ded23d1
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/yt-dlp/yt-dlp/releases/tag/2026.03.13
Diff: https://github.com/yt-dlp/yt-dlp/compare/2026.03.03...2026.03.13
(cherry picked from commit 389424318c1ef50abea8003588b895bc8bb18de9)
---
 pkgs/by-name/yt/yt-dlp/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/yt/yt-dlp/package.nix b/pkgs/by-name/yt/yt-dlp/package.nix
index f3bfaa7f894d..d1fc413456d4 100644
--- a/pkgs/by-name/yt/yt-dlp/package.nix
+++ b/pkgs/by-name/yt/yt-dlp/package.nix
@@ -21,14 +21,14 @@ python3Packages.buildPythonApplication rec {
   # The websites yt-dlp deals with are a very moving target. That means that
   # downloads break constantly. Because of that, updates should always be backported
   # to the latest stable release.
-  version = "2026.03.03";
+  version = "2026.03.13";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "yt-dlp";
     repo = "yt-dlp";
     tag = version;
-    hash = "sha256-BPZzMT1IrZvgva/m5tYMaDYoUaP3VmpmcYeOUOwuoUY=";
+    hash = "sha256-Sx5otasIqQW8n37cVqGI9j6biwMcEMIboLcyC1dkexk=";
   };
 
   postPatch = ''
