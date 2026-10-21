From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] mullvad-browser: 15.0.25 -> 15.0.26
Date: Wed, 21 Oct 2026 13:52:51 +0000
Message-ID: <576849.patch.1cd27061227a@nixpkgs.nixlore.dev>
In-Reply-To: <576849@nixpkgs.nixlore.dev>
References: <576849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576849/commits/1cd27061227a28986793c04541230e9c8f9e09f4
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

changelog: https://gitlab.torproject.org/tpo/applications/tor-browser-build/-/raw/mb-15.0.26-build1/projects/browser/Bundle-Data/Docs-MB/ChangeLog.txt
(cherry picked from commit 6408c821098e0a3f4a57b84a72f24c80f9ed93c6)
---
 pkgs/by-name/mu/mullvad-browser/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mu/mullvad-browser/package.nix b/pkgs/by-name/mu/mullvad-browser/package.nix
index 43e3bc33fc79..9f7ca52db0d6 100644
--- a/pkgs/by-name/mu/mullvad-browser/package.nix
+++ b/pkgs/by-name/mu/mullvad-browser/package.nix
@@ -97,7 +97,7 @@ let
     ++ lib.optionals mediaSupport [ ffmpeg_7 ]
   );
 
-  version = "15.0.25";
+  version = "15.0.26";
 
   sources = {
     x86_64-linux = fetchurl {
@@ -109,7 +109,7 @@ let
         "https://tor.eff.org/dist/mullvadbrowser/${version}/mullvad-browser-linux-x86_64-${version}.tar.xz"
         "https://tor.calyxinstitute.org/dist/mullvadbrowser/${version}/mullvad-browser-linux-x86_64-${version}.tar.xz"
       ];
-      hash = "sha256-vlU8kViCqOmtxrSE9RdJ7DjCH0VLWd0fcSs4vwtC3gw=";
+      hash = "sha256-MKkfpXnigxoyCEHwhhMT/aj7XncmdUmARpWWaN4ngHk=";
     };
   };
 
