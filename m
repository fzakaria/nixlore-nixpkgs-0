From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/2]_tor-browser:_16.0.1_=E2=86=92_16.0.3?=
Date: Tue, 24 Nov 2026 21:30:46 +0000
Message-ID: <592712.patch.94b0f20ee85e@nixpkgs.nixlore.dev>
In-Reply-To: <592712@nixpkgs.nixlore.dev>
References: <592712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592712/commits/94b0f20ee85ed8f81163fcc72a1d409ed869cd84
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

tb changelog: https://gitlab.torproject.org/tpo/applications/tor-browser-build/-/raw/tbb-16.0.3-build1/projects/browser/Bundle-Data/Docs-TBB/ChangeLog.txt
firefox esr: https://www.firefox.com/en-US/firefox/153.8.0/releasenotes/
firefox advisory: https://www.mozilla.org/en-US/security/advisories/mfsa2026-133/

(cherry picked from commit bab8caccc0f0176db6e9b6e4b3cfedc9dc3d7f8c)
---
 pkgs/by-name/to/tor-browser/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/to/tor-browser/package.nix b/pkgs/by-name/to/tor-browser/package.nix
index 1d54375b6ba7..f8695b08c71e 100644
--- a/pkgs/by-name/to/tor-browser/package.nix
+++ b/pkgs/by-name/to/tor-browser/package.nix
@@ -102,7 +102,7 @@ let
     ++ lib.optionals mediaSupport [ ffmpeg_8 ]
   );
 
-  version = "16.0.1";
+  version = "16.0.3";
 
   sources = {
     x86_64-linux = fetchurl {
@@ -115,7 +115,7 @@ let
         "mirror://sourceforge/project/tor-browser.mirror/16.0/tor-browser-linux-x86_64-${version}.tar.xz"
         "https://cdimage.debian.org/mirror/torproject.org/dist/torbrowser/${version}/tor-browser-linux-x86_64-${version}.tar.xz"
       ];
-      hash = "sha256-WzatYQwgyB+qcsryfRzToR8UoyfDILTOxYFAABa6eLA=";
+      hash = "sha256-sDnWmVTJQcPjb7gTlBisrZvBnBEBip62z8q7WmL92r4=";
     };
 
     aarch64-linux = fetchurl {
@@ -128,7 +128,7 @@ let
         "mirror://sourceforge/project/tor-browser.mirror/16.0/tor-browser-linux-aarch64-${version}.tar.xz"
         "https://cdimage.debian.org/mirror/torproject.org/dist/torbrowser/${version}/tor-browser-linux-aarch64-${version}.tar.xz"
       ];
-      hash = "sha256-Tup5yHpnQaR3e+9zduN0VlqUGrP3WLwyvyJCW1QXADE=";
+      hash = "sha256-yycnMDqUzvuDHYv0RS7vmltx4+wOTUnYskPICfspsHA=";
     };
   };
 
