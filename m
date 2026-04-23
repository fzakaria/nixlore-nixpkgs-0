From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] tor-browser: add whispersofthedawn as maintainer
Date: Thu, 23 Apr 2026 13:35:57 +0000
Message-ID: <512781.patch.39cdf30656b7@nixpkgs.nixlore.dev>
In-Reply-To: <512781@nixpkgs.nixlore.dev>
References: <512781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512781/commits/39cdf30656b7cc4362d0221c26cd1b5d3db614f7
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 2677f9eaa50bdc66f9a900560d08e8d1e6f338d8)
---
 pkgs/by-name/to/tor-browser/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/to/tor-browser/package.nix b/pkgs/by-name/to/tor-browser/package.nix
index 466ec070e238..568926e1d240 100644
--- a/pkgs/by-name/to/tor-browser/package.nix
+++ b/pkgs/by-name/to/tor-browser/package.nix
@@ -355,6 +355,7 @@ stdenv.mkDerivation rec {
       hax404
       joachifm
       panicgh
+      whispersofthedawn
     ];
     # MPL2.0+, GPL+, &c.  While it's not entirely clear whether
     # the compound is "libre" in a strict sense (some components place certain
