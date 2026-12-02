From: "Niklas Korz" <niklas@niklaskorz.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mastodon: 4.7.6 -> 4.7.7
Date: Wed, 02 Dec 2026 19:38:00 +0000
Message-ID: <596773.patch.e8fc616163d0@nixpkgs.nixlore.dev>
In-Reply-To: <596773@nixpkgs.nixlore.dev>
References: <596773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596773/commits/e8fc616163d06aedc9cc3d2da0de3300bb8b6485
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/mastodon/mastodon/releases/tag/v4.7.7

Fixes GHSA-5j82-r5fw-73xp

(cherry picked from commit 1a221cd042a4ece3d25f52cfa5c6a48f52ab8692)
---
 pkgs/by-name/ma/mastodon/source.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ma/mastodon/source.nix b/pkgs/by-name/ma/mastodon/source.nix
index 1ce36312f196..b0d5295e7317 100644
--- a/pkgs/by-name/ma/mastodon/source.nix
+++ b/pkgs/by-name/ma/mastodon/source.nix
@@ -5,14 +5,14 @@
   patches ? [ ],
 }:
 let
-  version = "4.7.6";
+  version = "4.7.7";
 in
 applyPatches {
   src = fetchFromGitHub {
     owner = "mastodon";
     repo = "mastodon";
     rev = "v${version}";
-    hash = "sha256-dAnTfsKcYzAlLgSwoUpTiEiPsxukYd64WRI8SEG/Vks=";
+    hash = "sha256-sDTQCPQbQM7HL7Xny6eF7Q66TWm6VMctrvBE6iU235c=";
     passthru = {
       inherit version;
       yarnHash = "sha256-PTyRdKzbDTjXtIWuaFK1zY3Q1ThTXTdoit+ZUKL7mGE=";
