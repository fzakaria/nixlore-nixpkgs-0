From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] icestudio: 0.12-unstable-2026-02-16 -> 0.12-unstable-2026-05-28
Date: Thu, 04 Jun 2026 00:15:43 +0000
Message-ID: <527797.patch.da729a51e53d@nixpkgs.nixlore.dev>
In-Reply-To: <527797@nixpkgs.nixlore.dev>
References: <527797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527797/commits/da729a51e53d3bc86f06e682263b84385ebd5adc
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ic/icestudio/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ic/icestudio/package.nix b/pkgs/by-name/ic/icestudio/package.nix
index 8c98baeed5ab..025a837aaffc 100644
--- a/pkgs/by-name/ic/icestudio/package.nix
+++ b/pkgs/by-name/ic/icestudio/package.nix
@@ -13,13 +13,13 @@
 
 let
   # Use unstable because it has improvements for finding python
-  version = "0.12-unstable-2026-02-16";
+  version = "0.12-unstable-2026-05-28";
 
   src = fetchFromGitHub {
     owner = "FPGAwars";
     repo = "icestudio";
-    rev = "3398b694f7d8eeda47fae37067a66f011ce22880";
-    hash = "sha256-OJQepq424ml86LHMfkexArwC7LWoXgJP1UEkqwSXtmY=";
+    rev = "cfa40bd83ada8d7f3594c2cd60e39d2d63ff14d0";
+    hash = "sha256-vp4cLDK2mfheLw+0ysNjKW5bbrm806Y6sHkSpEgWo4U=";
   };
 
   collection = fetchurl {
