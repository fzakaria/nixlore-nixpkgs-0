From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sarasa-gothic: 1.0.43 -> 1.0.44
Date: Thu, 26 Nov 2026 21:38:46 +0000
Message-ID: <593862.patch.e41034d121f5@nixpkgs.nixlore.dev>
In-Reply-To: <593862@nixpkgs.nixlore.dev>
References: <593862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593862/commits/e41034d121f5b7ce3696f334960b359c5d038b68
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sa/sarasa-gothic/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sa/sarasa-gothic/package.nix b/pkgs/by-name/sa/sarasa-gothic/package.nix
index 34551d912ce0..b7df8d11681a 100644
--- a/pkgs/by-name/sa/sarasa-gothic/package.nix
+++ b/pkgs/by-name/sa/sarasa-gothic/package.nix
@@ -8,13 +8,13 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "sarasa-gothic";
-  version = "1.0.43";
+  version = "1.0.44";
 
   src = fetchurl {
     # Use the 'ttc' files here for a smaller closure size.
     # (Using 'ttf' files gives a closure size about 15x larger, as of November 2021.)
     url = "https://github.com/be5invis/Sarasa-Gothic/releases/download/v${finalAttrs.version}/Sarasa-TTC-${finalAttrs.version}.zip";
-    hash = "sha256-CBjhhgYrAb7iePKyc5qvtNJxqSRWsHyKV3+itA6H1IY=";
+    hash = "sha256-DL1APtPzHtWIoL8fe559CDB7J4YVwzWPJ7cj4BNaGIc=";
   };
 
   sourceRoot = ".";
