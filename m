From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] mullvad-browser: 16.0.3 -> 16.0.4
Date: Tue, 08 Dec 2026 15:07:30 +0000
Message-ID: <599376.patch.ecabaf923aa7@nixpkgs.nixlore.dev>
In-Reply-To: <599376@nixpkgs.nixlore.dev>
References: <599376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599376/commits/ecabaf923aa73a7d93ccb23e000e0d97b9948610
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

mb changelog: https://gitlab.torproject.org/tpo/applications/tor-browser-build/-/raw/mb-16.0.4-build1/projects/browser/Bundle-Data/Docs-MB/ChangeLog.txt
firefox esr: https://www.firefox.com/en-US/firefox/153.9.0/releasenotes/

(cherry picked from commit 67ec143efc331f7aa835ab6bc285a45d978c1507)
---
 pkgs/by-name/mu/mullvad-browser/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mu/mullvad-browser/package.nix b/pkgs/by-name/mu/mullvad-browser/package.nix
index fa7d5c6ee10c..e816ec27b1bd 100644
--- a/pkgs/by-name/mu/mullvad-browser/package.nix
+++ b/pkgs/by-name/mu/mullvad-browser/package.nix
@@ -97,7 +97,7 @@ let
     ++ lib.optionals mediaSupport [ ffmpeg_8 ]
   );
 
-  version = "16.0.3";
+  version = "16.0.4";
 
   sources = {
     x86_64-linux = fetchurl {
@@ -109,7 +109,7 @@ let
         "https://tor.eff.org/dist/mullvadbrowser/${version}/mullvad-browser-linux-x86_64-${version}.tar.xz"
         "https://tor.calyxinstitute.org/dist/mullvadbrowser/${version}/mullvad-browser-linux-x86_64-${version}.tar.xz"
       ];
-      hash = "sha256-c96tuY7a48qI1mB2gb2QTpy6Ye/UKThpcOLuV0n4a+0=";
+      hash = "sha256-2EwEOYcrLnvAIb6abo1eSGM364TErd28OTCTk2h3ZKw=";
     };
 
     aarch64-linux = fetchurl {
@@ -121,7 +121,7 @@ let
         "https://tor.eff.org/dist/mullvadbrowser/${version}/mullvad-browser-linux-aarch64-${version}.tar.xz"
         "https://tor.calyxinstitute.org/dist/mullvadbrowser/${version}/mullvad-browser-linux-aarch64-${version}.tar.xz"
       ];
-      hash = "sha256-iKy/THMZMqLzgkbXtT0uvqguBoOoxNQ90zK9NAPsuGI=";
+      hash = "sha256-HWze2n1yjcsXWqPwT8oL5RRmI+XtcC7RpHXAnocQcJo=";
     };
   };
 
