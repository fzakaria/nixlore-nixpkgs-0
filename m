From: "whispers" <dawnofmidnight@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mullvad-browser: 15.0.2 -> 15.0.3
Date: Tue, 09 Dec 2025 20:18:35 +0000
Message-ID: <469388.patch.44fddc16adba@nixpkgs.nixlore.dev>
In-Reply-To: <469388@nixpkgs.nixlore.dev>
References: <469388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469388/commits/44fddc16adba2014af6edf26402d2eb440fbca5e
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Release announcement: https://github.com/mullvad/mullvad-browser/releases/tag/15.0.3
Corresponding Firefox ESR: https://www.firefox.com/en-US/firefox/140.6.0/releasenotes/
Fixed Firefox security vulnerabilites: https://www.mozilla.org/en-US/security/advisories/mfsa2025-94/

(cherry picked from commit 17ce0894819cd42f27fe485eea50d3f90f0b6dc1)
---
 pkgs/by-name/mu/mullvad-browser/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mu/mullvad-browser/package.nix b/pkgs/by-name/mu/mullvad-browser/package.nix
index b99df370bc72..4972aba704ca 100644
--- a/pkgs/by-name/mu/mullvad-browser/package.nix
+++ b/pkgs/by-name/mu/mullvad-browser/package.nix
@@ -97,7 +97,7 @@ let
     ++ lib.optionals mediaSupport [ ffmpeg ]
   );
 
-  version = "15.0.2";
+  version = "15.0.3";
 
   sources = {
     x86_64-linux = fetchurl {
@@ -109,7 +109,7 @@ let
         "https://tor.eff.org/dist/mullvadbrowser/${version}/mullvad-browser-linux-x86_64-${version}.tar.xz"
         "https://tor.calyxinstitute.org/dist/mullvadbrowser/${version}/mullvad-browser-linux-x86_64-${version}.tar.xz"
       ];
-      hash = "sha256-/bA3oVGVqrADLWPegdMCKsePczEqEHNLrFtJ242o1rI=";
+      hash = "sha256-qrjKGaS4GYp8C4LzElbN9/+v5MYKsVRHaZDsBZe2Bcs=";
     };
   };
 
