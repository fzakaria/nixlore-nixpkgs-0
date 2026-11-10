From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] tor-browser: 16.0 -> 16.0.1
Date: Tue, 10 Nov 2026 15:11:04 +0000
Message-ID: <586173.patch.cccec6b28a73@nixpkgs.nixlore.dev>
In-Reply-To: <586173@nixpkgs.nixlore.dev>
References: <586173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586173/commits/cccec6b28a73531411b80f2c9e94bb4b9ecc6d6d
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

tb changelog: https://gitlab.torproject.org/tpo/applications/tor-browser-build/-/raw/tbb-16.0.1-build1/projects/browser/Bundle-Data/Docs-TBB/ChangeLog.txt
firefox esr: https://www.firefox.com/en-US/firefox/153.7.0/releasenotes/

(cherry picked from commit ed34c002914e91922511bef9f3ef9e88e40ee539)
---
 pkgs/by-name/to/tor-browser/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/to/tor-browser/package.nix b/pkgs/by-name/to/tor-browser/package.nix
index 87931f5ab6a3..057dd3c04f21 100644
--- a/pkgs/by-name/to/tor-browser/package.nix
+++ b/pkgs/by-name/to/tor-browser/package.nix
@@ -102,7 +102,7 @@ let
     ++ lib.optionals mediaSupport [ ffmpeg_8 ]
   );
 
-  version = "16.0";
+  version = "16.0.1";
 
   sources = {
     x86_64-linux = fetchurl {
@@ -112,7 +112,7 @@ let
         "https://tor.eff.org/dist/torbrowser/${version}/tor-browser-linux-x86_64-${version}.tar.xz"
         "https://tor.calyxinstitute.org/dist/torbrowser/${version}/tor-browser-linux-x86_64-${version}.tar.xz"
       ];
-      hash = "sha256-3jNwtnOJwoSHOM3VFbsuOyMqSukykOrnQYXExDopGiQ=";
+      hash = "sha256-WzatYQwgyB+qcsryfRzToR8UoyfDILTOxYFAABa6eLA=";
     };
 
     aarch64-linux = fetchurl {
@@ -122,7 +122,7 @@ let
         "https://tor.eff.org/dist/torbrowser/${version}/tor-browser-linux-aarch64-${version}.tar.xz"
         "https://tor.calyxinstitute.org/dist/torbrowser/${version}/tor-browser-linux-aarch64-${version}.tar.xz"
       ];
-      hash = "sha256-HMUMziBz1IyIKZSX54bVH299ZtXPONMuMAd3LWwUanc=";
+      hash = "sha256-Tup5yHpnQaR3e+9zduN0VlqUGrP3WLwyvyJCW1QXADE=";
     };
   };
 
