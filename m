From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] _64gram: 1.2.5 -> 1.2.6
Date: Thu, 06 Aug 2026 17:12:22 +0000
Message-ID: <549936.patch.6dd92175515c@nixpkgs.nixlore.dev>
In-Reply-To: <549936@nixpkgs.nixlore.dev>
References: <549936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549936/commits/6dd92175515cf16dc8652565dce1ff1855c197a6
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/TDesktop-x64/tdesktop/compare/v1.2.5...v1.2.6

Changelog: https://github.com/TDesktop-x64/tdesktop/releases/tag/v1.2.6
---
 pkgs/by-name/_6/_64gram/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/_6/_64gram/package.nix b/pkgs/by-name/_6/_64gram/package.nix
index c87d829cb39d..8471eae19165 100644
--- a/pkgs/by-name/_6/_64gram/package.nix
+++ b/pkgs/by-name/_6/_64gram/package.nix
@@ -10,13 +10,13 @@ telegram-desktop.override {
   inherit withWebkit;
   unwrapped = telegram-desktop.unwrapped.overrideAttrs (old: rec {
     pname = "64gram-unwrapped";
-    version = "1.2.5";
+    version = "1.2.6";
 
     src = fetchFromGitHub {
       owner = "TDesktop-x64";
       repo = "tdesktop";
       tag = "v${version}";
-      hash = "sha256-CcYcdSgeVEbGKOzim+Q/gIxMIfDGaSStF4cLLttA+SM=";
+      hash = "sha256-BMNoAYwvkh4L81/cI/AeyXQjCqiygjiXpOOOgBUmhPY=";
       fetchSubmodules = true;
     };
 
