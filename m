From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] _64gram: 1.2.10 -> 1.2.11
Date: Fri, 06 Nov 2026 20:52:10 +0000
Message-ID: <584153.patch.d1b89d2ea41b@nixpkgs.nixlore.dev>
In-Reply-To: <584153@nixpkgs.nixlore.dev>
References: <584153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584153/commits/d1b89d2ea41b5d3cfea890dc18879d3eefb9b2e8
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/TDesktop-x64/tdesktop/compare/v1.2.10...v1.2.11

Changelog: https://github.com/TDesktop-x64/tdesktop/releases/tag/v1.2.11
---
 pkgs/by-name/_6/_64gram/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/_6/_64gram/package.nix b/pkgs/by-name/_6/_64gram/package.nix
index 3d66027ce19c..b1cc8a757cb5 100644
--- a/pkgs/by-name/_6/_64gram/package.nix
+++ b/pkgs/by-name/_6/_64gram/package.nix
@@ -11,13 +11,13 @@ telegram-desktop.override {
   inherit withWebkit;
   unwrapped = telegram-desktop.unwrapped.overrideAttrs (old: rec {
     pname = "64gram-unwrapped";
-    version = "1.2.10";
+    version = "1.2.11";
 
     src = fetchFromGitHub {
       owner = "TDesktop-x64";
       repo = "tdesktop";
       tag = "v${version}";
-      hash = "sha256-EOXEkXuLJ2p9Y4BBekK7sz5/zkXS570r1npIX6o+o4E=";
+      hash = "sha256-8Q6OtgIoSHSRC8MN6row/rx4lQVgQ3eQZmijskPsTBg=";
       fetchSubmodules = true;
     };
 
