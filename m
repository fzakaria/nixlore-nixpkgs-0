From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 059/100] top-level/release-haskell.nix: remove wstunnel
Date: Thu, 31 Jul 2025 10:48:55 +0000
Message-ID: <429810.patch.7040b77b40b5@nixpkgs.nixlore.dev>
In-Reply-To: <429810@nixpkgs.nixlore.dev>
References: <429810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429810/commits/7040b77b40b52155b62db484aafc2987883ba050
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

wstunnel >= 7.0.0 has been rewritten in Rust. haskellPackages.wstunnel
still exists and points to the old version. It is broken nowadays which
is probably fine.
---
 pkgs/top-level/release-haskell.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/top-level/release-haskell.nix b/pkgs/top-level/release-haskell.nix
index f5c348c841b5..2238dc9d05ba 100644
--- a/pkgs/top-level/release-haskell.nix
+++ b/pkgs/top-level/release-haskell.nix
@@ -379,7 +379,6 @@ let
         uqm
         uuagc
         # vaultenv: broken by connection on 2024-03-16
-        wstunnel
         xmobar
         xmonadctl
         xmonad-with-packages
