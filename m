From: "Myzel394" <myzel394.xyllian@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] claude-usage-tracker: 3.2.0 -> 3.3.0
Date: Sun, 30 Aug 2026 09:06:19 +0000
Message-ID: <557941.patch.06f6106ce8b6@nixpkgs.nixlore.dev>
In-Reply-To: <557941@nixpkgs.nixlore.dev>
References: <557941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557941/commits/06f6106ce8b6a781f5d0cda8364a1b3218b75c13
X-GitHub-Login: Myzel394
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/hamed-elfayome/Claude-Usage-Tracker/compare/v3.2.0...v3.3.0

Changelog: https://github.com/hamed-elfayome/Claude-Usage-Tracker/releases/tag/v3.3.0
---
 pkgs/by-name/cl/claude-usage-tracker/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/cl/claude-usage-tracker/package.nix b/pkgs/by-name/cl/claude-usage-tracker/package.nix
index ee882c953e8a..4e9bee821352 100644
--- a/pkgs/by-name/cl/claude-usage-tracker/package.nix
+++ b/pkgs/by-name/cl/claude-usage-tracker/package.nix
@@ -7,11 +7,11 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "claude-usage-tracker";
-  version = "3.2.0";
+  version = "3.3.0";
 
   src = fetchzip {
     url = "https://github.com/hamed-elfayome/Claude-Usage-Tracker/releases/download/v${finalAttrs.version}/Claude-Usage.zip";
-    hash = "sha256-V8fc5OuEBHf4w0fe5QX9znSLlu/xGkycVi3JzShVk+A=";
+    hash = "sha256-aej/qj8g9cm+ns8FbCdWB8bq488x2Hgs/AL8aBIYm5I=";
     stripRoot = false;
   };
 
