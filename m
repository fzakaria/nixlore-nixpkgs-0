From: "Niklas Korz" <niklas@niklaskorz.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mastodon: 4.6.12 -> 4.6.13
Date: Wed, 02 Dec 2026 16:51:30 +0000
Message-ID: <596706.patch.e0b3006adcd0@nixpkgs.nixlore.dev>
In-Reply-To: <596706@nixpkgs.nixlore.dev>
References: <596706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596706/commits/e0b3006adcd0424fffcedd6eba232b6618ffc9b9
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/mastodon/mastodon/releases/tag/v4.6.13

Fixes GHSA-5j82-r5fw-73xp

Not-cherry-picked-because: master is on 4.7.x
---
 pkgs/by-name/ma/mastodon/source.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ma/mastodon/source.nix b/pkgs/by-name/ma/mastodon/source.nix
index 9afb26565130..f7c658bf546f 100644
--- a/pkgs/by-name/ma/mastodon/source.nix
+++ b/pkgs/by-name/ma/mastodon/source.nix
@@ -5,14 +5,14 @@
   patches ? [ ],
 }:
 let
-  version = "4.6.12";
+  version = "4.6.13";
 in
 applyPatches {
   src = fetchFromGitHub {
     owner = "mastodon";
     repo = "mastodon";
     rev = "v${version}";
-    hash = "sha256-odOxHfSJvEOlTWG+hHbGtdL9jssOIs41nsL3BUythHQ=";
+    hash = "sha256-+Etrqt1GehrHiaULj3EjcXm4jaqSIc0pv/qh20W8Dt4=";
     passthru = {
       inherit version;
       yarnHash = "sha256-VlOG91ZuO+1UXTbtwIrYUbqHjmSfPSfLhrf4TxCJqJ0=";
