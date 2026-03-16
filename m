From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] _64gram: 1.1.93 -> 1.1.94
Date: Mon, 16 Mar 2026 22:52:57 +0000
Message-ID: <500542.patch.bc49249db1e1@nixpkgs.nixlore.dev>
In-Reply-To: <500542@nixpkgs.nixlore.dev>
References: <500542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500542/commits/bc49249db1e10cf22492ed0e005b4dd9a7eff755
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/TDesktop-x64/tdesktop/compare/v1.1.93...v1.1.94

Changelog: https://github.com/TDesktop-x64/tdesktop/releases/tag/v1.1.94
(cherry picked from commit ed6aeff786fb379a858b4820ec117cde07c0055f)
---
 pkgs/by-name/_6/_64gram/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/_6/_64gram/package.nix b/pkgs/by-name/_6/_64gram/package.nix
index d0e5002c6115..61861c856227 100644
--- a/pkgs/by-name/_6/_64gram/package.nix
+++ b/pkgs/by-name/_6/_64gram/package.nix
@@ -10,13 +10,13 @@ telegram-desktop.override {
   inherit withWebkit;
   unwrapped = telegram-desktop.unwrapped.overrideAttrs (old: rec {
     pname = "64gram-unwrapped";
-    version = "1.1.93";
+    version = "1.1.94";
 
     src = fetchFromGitHub {
       owner = "TDesktop-x64";
       repo = "tdesktop";
       tag = "v${version}";
-      hash = "sha256-AwzTmEaN6MsJNq1W+cyAbg+QkYrPaV2LXmt3NzKc/vQ=";
+      hash = "sha256-pMcG0B3YxrvvaLsC2yWJsm9wHpv5+xLtp+wQhRtJ38Q=";
       fetchSubmodules = true;
     };
 
