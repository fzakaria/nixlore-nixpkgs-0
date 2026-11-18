From: "Myzel394" <myzel394.xyllian@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] claude-usage-tracker: 3.3.0 -> 3.4.0
Date: Wed, 18 Nov 2026 11:27:14 +0000
Message-ID: <589891.patch.ca9b14816609@nixpkgs.nixlore.dev>
In-Reply-To: <589891@nixpkgs.nixlore.dev>
References: <589891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589891/commits/ca9b148166094c6fa83efcf9ba9e5a5b2a4fc1d0
X-GitHub-Login: Myzel394
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/hamed-elfayome/Claude-Usage-Tracker/compare/v3.3.0...v3.4.0

Changelog: https://github.com/hamed-elfayome/Claude-Usage-Tracker/releases/tag/v3.4.0
---
 pkgs/by-name/cl/claude-usage-tracker/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/cl/claude-usage-tracker/package.nix b/pkgs/by-name/cl/claude-usage-tracker/package.nix
index 4e9bee821352..518572d9ec8f 100644
--- a/pkgs/by-name/cl/claude-usage-tracker/package.nix
+++ b/pkgs/by-name/cl/claude-usage-tracker/package.nix
@@ -7,11 +7,11 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "claude-usage-tracker";
-  version = "3.3.0";
+  version = "3.4.0";
 
   src = fetchzip {
     url = "https://github.com/hamed-elfayome/Claude-Usage-Tracker/releases/download/v${finalAttrs.version}/Claude-Usage.zip";
-    hash = "sha256-aej/qj8g9cm+ns8FbCdWB8bq488x2Hgs/AL8aBIYm5I=";
+    hash = "sha256-P3BA1L5tRScJWgsgCPU6283AusEkpEBGhedMEhHxDBw=";
     stripRoot = false;
   };
 
