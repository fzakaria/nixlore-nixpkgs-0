From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mullvad-browser: 16.0.1 -> 16.0.2
Date: Thu, 19 Nov 2026 00:43:38 +0000
Message-ID: <590179.patch.c9bf6f5a45ba@nixpkgs.nixlore.dev>
In-Reply-To: <590179@nixpkgs.nixlore.dev>
References: <590179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590179/commits/c9bf6f5a45ba3756ec77eefd75bfac19b6ca7864
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

changelog: https://gitlab.torproject.org/tpo/applications/tor-browser-build/-/raw/mb-16.0.2-build1/projects/browser/Bundle-Data/Docs-MB/ChangeLog.txt

a quick unscheduled release from upstream to prepare for quad9 shutting
down operations in france thanks to some legal bullshit.

(cherry picked from commit 746fec45ce10c214195e13e1fcb796361e7bcd13)
---
 pkgs/by-name/mu/mullvad-browser/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mu/mullvad-browser/package.nix b/pkgs/by-name/mu/mullvad-browser/package.nix
index a457bfcb1658..b9f679af2f3b 100644
--- a/pkgs/by-name/mu/mullvad-browser/package.nix
+++ b/pkgs/by-name/mu/mullvad-browser/package.nix
@@ -97,7 +97,7 @@ let
     ++ lib.optionals mediaSupport [ ffmpeg_8 ]
   );
 
-  version = "16.0.1";
+  version = "16.0.2";
 
   sources = {
     x86_64-linux = fetchurl {
@@ -109,7 +109,7 @@ let
         "https://tor.eff.org/dist/mullvadbrowser/${version}/mullvad-browser-linux-x86_64-${version}.tar.xz"
         "https://tor.calyxinstitute.org/dist/mullvadbrowser/${version}/mullvad-browser-linux-x86_64-${version}.tar.xz"
       ];
-      hash = "sha256-wXYMkYIyoqILuRrS+iPKH2Y5rzpOkfd0y6sFidbCJEY=";
+      hash = "sha256-wDvqADFOs0RigMqFH3GnY7AMfA0d1H1CXQSVBjrmyf4=";
     };
 
     aarch64-linux = fetchurl {
@@ -121,7 +121,7 @@ let
         "https://tor.eff.org/dist/mullvadbrowser/${version}/mullvad-browser-linux-aarch64-${version}.tar.xz"
         "https://tor.calyxinstitute.org/dist/mullvadbrowser/${version}/mullvad-browser-linux-aarch64-${version}.tar.xz"
       ];
-      hash = "sha256-9BiKm9ytkYLLW7QwajLKfDi+nP/QXrSk46JMBN9fKss=";
+      hash = "sha256-VWZDItDlywpx1A6uSOQEl7QXrL/7sLke3K7L6LkCPp0=";
     };
   };
 
