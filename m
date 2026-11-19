From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] _64gram: 1.2.11 -> 1.2.13
Date: Thu, 19 Nov 2026 20:52:51 +0000
Message-ID: <590593.patch.baf0bb1c49a8@nixpkgs.nixlore.dev>
In-Reply-To: <590593@nixpkgs.nixlore.dev>
References: <590593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590593/commits/baf0bb1c49a8f2afcc31c4c23eecabad69612598
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/TDesktop-x64/tdesktop/compare/v1.2.11...v1.2.13

Changelog: https://github.com/TDesktop-x64/tdesktop/releases/tag/v1.2.13
---
 pkgs/by-name/_6/_64gram/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/_6/_64gram/package.nix b/pkgs/by-name/_6/_64gram/package.nix
index b1cc8a757cb5..333fa0b33cc9 100644
--- a/pkgs/by-name/_6/_64gram/package.nix
+++ b/pkgs/by-name/_6/_64gram/package.nix
@@ -11,13 +11,13 @@ telegram-desktop.override {
   inherit withWebkit;
   unwrapped = telegram-desktop.unwrapped.overrideAttrs (old: rec {
     pname = "64gram-unwrapped";
-    version = "1.2.11";
+    version = "1.2.13";
 
     src = fetchFromGitHub {
       owner = "TDesktop-x64";
       repo = "tdesktop";
       tag = "v${version}";
-      hash = "sha256-8Q6OtgIoSHSRC8MN6row/rx4lQVgQ3eQZmijskPsTBg=";
+      hash = "sha256-hY3WBLNnmb5s4BtVBaQ+A6jNTEqN3k50EFxmpiZlkWQ=";
       fetchSubmodules = true;
     };
 
