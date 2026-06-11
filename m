From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] _64gram: 1.2.3 -> 1.2.5
Date: Thu, 11 Jun 2026 00:11:10 +0000
Message-ID: <530553.patch.cab46d668862@nixpkgs.nixlore.dev>
In-Reply-To: <530553@nixpkgs.nixlore.dev>
References: <530553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530553/commits/cab46d668862f7a0b15e2f4d03fe92468df39005
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/TDesktop-x64/tdesktop/compare/v1.2.3...v1.2.5

Changelog: https://github.com/TDesktop-x64/tdesktop/releases/tag/v1.2.5
---
 pkgs/by-name/_6/_64gram/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/_6/_64gram/package.nix b/pkgs/by-name/_6/_64gram/package.nix
index 57ff6d310b37..c87d829cb39d 100644
--- a/pkgs/by-name/_6/_64gram/package.nix
+++ b/pkgs/by-name/_6/_64gram/package.nix
@@ -10,13 +10,13 @@ telegram-desktop.override {
   inherit withWebkit;
   unwrapped = telegram-desktop.unwrapped.overrideAttrs (old: rec {
     pname = "64gram-unwrapped";
-    version = "1.2.3";
+    version = "1.2.5";
 
     src = fetchFromGitHub {
       owner = "TDesktop-x64";
       repo = "tdesktop";
       tag = "v${version}";
-      hash = "sha256-P/Tka5XFKBcjCJ8PnayTfU/uQhhuzWm3WJdlx7wIoJs=";
+      hash = "sha256-CcYcdSgeVEbGKOzim+Q/gIxMIfDGaSStF4cLLttA+SM=";
       fetchSubmodules = true;
     };
 
