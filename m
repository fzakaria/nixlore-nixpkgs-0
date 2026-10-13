From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] mullvad-browser: 15.0.24 -> 15.0.25
Date: Tue, 13 Oct 2026 08:46:16 +0000
Message-ID: <573530.patch.80dd964f5833@nixpkgs.nixlore.dev>
In-Reply-To: <573530@nixpkgs.nixlore.dev>
References: <573530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573530/commits/80dd964f58331c3e7c6915696587d95176489ee0
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

changelog: https://gitlab.torproject.org/tpo/applications/tor-browser-build/-/raw/mb-15.0.25-build1/projects/browser/Bundle-Data/Docs-MB/ChangeLog.txt

unfortunately, this release has no corresponding firefox esr as firefox
140esr became end-of-life on 2026-09-29. this release contains security
fixes backported from ff 158, but hopefully 16.0/153esr is released
soon….

(cherry picked from commit 01d9169a7360702b977e0638460816cfbb5fb4c2)
---
 pkgs/by-name/mu/mullvad-browser/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mu/mullvad-browser/package.nix b/pkgs/by-name/mu/mullvad-browser/package.nix
index 076e87580fa9..43e3bc33fc79 100644
--- a/pkgs/by-name/mu/mullvad-browser/package.nix
+++ b/pkgs/by-name/mu/mullvad-browser/package.nix
@@ -97,7 +97,7 @@ let
     ++ lib.optionals mediaSupport [ ffmpeg_7 ]
   );
 
-  version = "15.0.24";
+  version = "15.0.25";
 
   sources = {
     x86_64-linux = fetchurl {
@@ -109,7 +109,7 @@ let
         "https://tor.eff.org/dist/mullvadbrowser/${version}/mullvad-browser-linux-x86_64-${version}.tar.xz"
         "https://tor.calyxinstitute.org/dist/mullvadbrowser/${version}/mullvad-browser-linux-x86_64-${version}.tar.xz"
       ];
-      hash = "sha256-vKVlZ2t9S66AZQ82fUw+csRQtMvOJLrJbbetS33Fb+o=";
+      hash = "sha256-vlU8kViCqOmtxrSE9RdJ7DjCH0VLWd0fcSs4vwtC3gw=";
     };
   };
 
