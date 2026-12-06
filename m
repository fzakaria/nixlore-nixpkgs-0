From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 065/100] flexget: 3.22.14 -> 3.22.17
Date: Sun, 06 Dec 2026 17:29:14 +0000
Message-ID: <598381.patch.d3fcc1e52c48@nixpkgs.nixlore.dev>
In-Reply-To: <598381@nixpkgs.nixlore.dev>
References: <598381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598381/commits/d3fcc1e52c4837940c9579aab31834f0847dc227
X-GitHub-Login: f2k1de
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fl/flexget/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fl/flexget/package.nix b/pkgs/by-name/fl/flexget/package.nix
index e4c6a5398c6f..46c2acc2383f 100644
--- a/pkgs/by-name/fl/flexget/package.nix
+++ b/pkgs/by-name/fl/flexget/package.nix
@@ -7,14 +7,14 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "flexget";
-  version = "3.22.14";
+  version = "3.22.17";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Flexget";
     repo = "Flexget";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-zWEYO4F2NScFh7U8ybXb0oStW0GPVPjqQ6a7nRhSxEM=";
+    hash = "sha256-UyvF9r5BOVYfQcAvSDlh+rAOSCSIvn4zHIXiKv83sus=";
   };
 
   pythonRelaxDeps = true;
