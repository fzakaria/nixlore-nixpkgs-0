From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] tor-browser: 16.0.3 -> 16.0.4
Date: Tue, 08 Dec 2026 15:07:29 +0000
Message-ID: <599376.patch.184f4e44e7ee@nixpkgs.nixlore.dev>
In-Reply-To: <599376@nixpkgs.nixlore.dev>
References: <599376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599376/commits/184f4e44e7ee7ed61a37073ee20a05fdeb4e53ae
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

tb changelog: https://gitlab.torproject.org/tpo/applications/tor-browser-build/-/raw/tbb-16.0.4-build2/projects/browser/Bundle-Data/Docs-TBB/ChangeLog.txt
firefox esr: https://www.firefox.com/en-US/firefox/153.9.0/releasenotes/

(cherry picked from commit d87604e45c6df9de5fcff38369439c81723bcac1)
---
 pkgs/by-name/to/tor-browser/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/to/tor-browser/package.nix b/pkgs/by-name/to/tor-browser/package.nix
index f8695b08c71e..84bdc2c060b6 100644
--- a/pkgs/by-name/to/tor-browser/package.nix
+++ b/pkgs/by-name/to/tor-browser/package.nix
@@ -102,7 +102,7 @@ let
     ++ lib.optionals mediaSupport [ ffmpeg_8 ]
   );
 
-  version = "16.0.3";
+  version = "16.0.4";
 
   sources = {
     x86_64-linux = fetchurl {
@@ -115,7 +115,7 @@ let
         "mirror://sourceforge/project/tor-browser.mirror/16.0/tor-browser-linux-x86_64-${version}.tar.xz"
         "https://cdimage.debian.org/mirror/torproject.org/dist/torbrowser/${version}/tor-browser-linux-x86_64-${version}.tar.xz"
       ];
-      hash = "sha256-sDnWmVTJQcPjb7gTlBisrZvBnBEBip62z8q7WmL92r4=";
+      hash = "sha256-jCoqIbaXJk5eb92dBkZCnbFGctLA0LTa47XJPcoSGFU=";
     };
 
     aarch64-linux = fetchurl {
@@ -128,7 +128,7 @@ let
         "mirror://sourceforge/project/tor-browser.mirror/16.0/tor-browser-linux-aarch64-${version}.tar.xz"
         "https://cdimage.debian.org/mirror/torproject.org/dist/torbrowser/${version}/tor-browser-linux-aarch64-${version}.tar.xz"
       ];
-      hash = "sha256-yycnMDqUzvuDHYv0RS7vmltx4+wOTUnYskPICfspsHA=";
+      hash = "sha256-q2gu2lvmK8A0HgWXPDGl9LBPttdBS1xnSC0FiVO2HEU=";
     };
   };
 
