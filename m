From: "Tom van Dijk" <18gatenmaker6@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 036/100] _64gram: 1.1.88 -> 1.1.93
Date: Thu, 15 Jan 2026 15:34:51 +0000
Message-ID: <480399.patch.102393193210@nixpkgs.nixlore.dev>
In-Reply-To: <480399@nixpkgs.nixlore.dev>
References: <480399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480399/commits/102393193210107f776d729532b95b62e3f7d376
X-GitHub-Login: FrostCoreAlt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelogs:
- https://github.com/TDesktop-x64/tdesktop/releases/tag/v1.1.89
- https://github.com/TDesktop-x64/tdesktop/releases/tag/v1.1.90
- https://github.com/TDesktop-x64/tdesktop/releases/tag/v1.1.91
- https://github.com/TDesktop-x64/tdesktop/releases/tag/v1.1.92
- https://github.com/TDesktop-x64/tdesktop/releases/tag/v1.1.93

(cherry picked from commit 52e66a876db83ab5ea6e8213e0ba5461040fee02)
---
 pkgs/by-name/_6/_64gram/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/_6/_64gram/package.nix b/pkgs/by-name/_6/_64gram/package.nix
index b96402195205..d0e5002c6115 100644
--- a/pkgs/by-name/_6/_64gram/package.nix
+++ b/pkgs/by-name/_6/_64gram/package.nix
@@ -10,13 +10,13 @@ telegram-desktop.override {
   inherit withWebkit;
   unwrapped = telegram-desktop.unwrapped.overrideAttrs (old: rec {
     pname = "64gram-unwrapped";
-    version = "1.1.88";
+    version = "1.1.93";
 
     src = fetchFromGitHub {
       owner = "TDesktop-x64";
       repo = "tdesktop";
       tag = "v${version}";
-      hash = "sha256-zC51hlfi4EwqaDBTQev7KAYvQmUMJl1RBWh5/By2GUU=";
+      hash = "sha256-AwzTmEaN6MsJNq1W+cyAbg+QkYrPaV2LXmt3NzKc/vQ=";
       fetchSubmodules = true;
     };
 
