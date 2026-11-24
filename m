From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_2/2]_mullvad-browser:_16.0.2_=E2=86=92_16.0.3?=
Date: Tue, 24 Nov 2026 21:30:47 +0000
Message-ID: <592712.patch.335606aea17c@nixpkgs.nixlore.dev>
In-Reply-To: <592712@nixpkgs.nixlore.dev>
References: <592712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592712/commits/335606aea17cfdec22310ab366bdc4ae260fb43c
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

mb changelog: https://gitlab.torproject.org/tpo/applications/tor-browser-build/-/raw/mb-16.0.3-build1/projects/browser/Bundle-Data/Docs-MB/ChangeLog.txt
firefox esr: https://www.firefox.com/en-US/firefox/153.8.0/releasenotes/
firefox advisory: https://www.mozilla.org/en-US/security/advisories/mfsa2026-133/

(cherry picked from commit 69a78d281be7836a7dd11ebd9a6df7f697c9773c)
---
 pkgs/by-name/mu/mullvad-browser/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mu/mullvad-browser/package.nix b/pkgs/by-name/mu/mullvad-browser/package.nix
index b9f679af2f3b..fa7d5c6ee10c 100644
--- a/pkgs/by-name/mu/mullvad-browser/package.nix
+++ b/pkgs/by-name/mu/mullvad-browser/package.nix
@@ -97,7 +97,7 @@ let
     ++ lib.optionals mediaSupport [ ffmpeg_8 ]
   );
 
-  version = "16.0.2";
+  version = "16.0.3";
 
   sources = {
     x86_64-linux = fetchurl {
@@ -109,7 +109,7 @@ let
         "https://tor.eff.org/dist/mullvadbrowser/${version}/mullvad-browser-linux-x86_64-${version}.tar.xz"
         "https://tor.calyxinstitute.org/dist/mullvadbrowser/${version}/mullvad-browser-linux-x86_64-${version}.tar.xz"
       ];
-      hash = "sha256-wDvqADFOs0RigMqFH3GnY7AMfA0d1H1CXQSVBjrmyf4=";
+      hash = "sha256-c96tuY7a48qI1mB2gb2QTpy6Ye/UKThpcOLuV0n4a+0=";
     };
 
     aarch64-linux = fetchurl {
@@ -121,7 +121,7 @@ let
         "https://tor.eff.org/dist/mullvadbrowser/${version}/mullvad-browser-linux-aarch64-${version}.tar.xz"
         "https://tor.calyxinstitute.org/dist/mullvadbrowser/${version}/mullvad-browser-linux-aarch64-${version}.tar.xz"
       ];
-      hash = "sha256-VWZDItDlywpx1A6uSOQEl7QXrL/7sLke3K7L6LkCPp0=";
+      hash = "sha256-iKy/THMZMqLzgkbXtT0uvqguBoOoxNQ90zK9NAPsuGI=";
     };
   };
 
