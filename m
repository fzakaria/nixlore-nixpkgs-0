From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mc-monitor: 0.18.1 -> 1.18.2
Date: Sat, 03 Oct 2026 19:55:09 +0000
Message-ID: <569946.patch.03024f2d2219@nixpkgs.nixlore.dev>
In-Reply-To: <569946@nixpkgs.nixlore.dev>
References: <569946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569946/commits/03024f2d22197eefdccf09abcc2a96bf0cfb7468
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mc/mc-monitor/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mc/mc-monitor/package.nix b/pkgs/by-name/mc/mc-monitor/package.nix
index bc5c5526b3bb..1775d12ffea4 100644
--- a/pkgs/by-name/mc/mc-monitor/package.nix
+++ b/pkgs/by-name/mc/mc-monitor/package.nix
@@ -8,18 +8,18 @@
 
 buildGoModule (finalAttrs: {
   pname = "mc-monitor";
-  version = "0.18.1";
+  version = "1.18.2";
 
   src = fetchFromGitHub {
     owner = "itzg";
     repo = "mc-monitor";
     tag = finalAttrs.version;
-    hash = "sha256-aVcP2aHDwy/Z80FchyvLPT2040n97j9YuF8ThJEOsL0=";
+    hash = "sha256-juHtv/6IAueimFul0LdhrWUnomfhhWmiMp2gK0/MfT8=";
   };
 
   __structuredAttrs = true;
 
-  vendorHash = "sha256-TgurVZ+CT0HgNwZTqoQ1dCmrgfMxXYkSAP9xtKzO3js=";
+  vendorHash = "sha256-kbhQVMu7RZ5R2prQ5yVeIFA/QXl/vRwRdWGNlHkUg3A=";
 
   # Upstream tests require network access
   doCheck = false;
