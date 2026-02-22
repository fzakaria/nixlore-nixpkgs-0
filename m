From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] icestudio: 0.12-unstable-2026-01-01 -> 0.12-unstable-2026-02-16
Date: Sun, 22 Feb 2026 21:55:23 +0000
Message-ID: <493142.patch.e9685bfdbaef@nixpkgs.nixlore.dev>
In-Reply-To: <493142@nixpkgs.nixlore.dev>
References: <493142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493142/commits/e9685bfdbaef5db4841606f0cf1a8e97faabe5f1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ic/icestudio/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ic/icestudio/package.nix b/pkgs/by-name/ic/icestudio/package.nix
index 8bc424022690..8c98baeed5ab 100644
--- a/pkgs/by-name/ic/icestudio/package.nix
+++ b/pkgs/by-name/ic/icestudio/package.nix
@@ -13,13 +13,13 @@
 
 let
   # Use unstable because it has improvements for finding python
-  version = "0.12-unstable-2026-01-01";
+  version = "0.12-unstable-2026-02-16";
 
   src = fetchFromGitHub {
     owner = "FPGAwars";
     repo = "icestudio";
-    rev = "85719eecf39bd7dd0800fdcb10891350c7c88279";
-    hash = "sha256-d63HPoCEgC4Ft+seWIi8rCuXckJVfe4mzxUCbEqMiDw=";
+    rev = "3398b694f7d8eeda47fae37067a66f011ce22880";
+    hash = "sha256-OJQepq424ml86LHMfkexArwC7LWoXgJP1UEkqwSXtmY=";
   };
 
   collection = fetchurl {
