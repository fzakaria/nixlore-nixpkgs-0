From: "Evgeny Kurnevsky" <kurnevsky@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mobile-config-firefox: 5.4.1 -> 5.5.1
Date: Sat, 17 Oct 2026 13:40:37 +0000
Message-ID: <575264.patch.36a3daed530d@nixpkgs.nixlore.dev>
In-Reply-To: <575264@nixpkgs.nixlore.dev>
References: <575264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575264/commits/36a3daed530d403bf94f2013553c15617ca67f87
X-GitHub-Login: kurnevsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/browsers/firefox/mobile-config.nix             | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/browsers/firefox/mobile-config.nix b/pkgs/applications/networking/browsers/firefox/mobile-config.nix
index 4866c7ab0c37..1136b6726a81 100644
--- a/pkgs/applications/networking/browsers/firefox/mobile-config.nix
+++ b/pkgs/applications/networking/browsers/firefox/mobile-config.nix
@@ -10,8 +10,8 @@ let
     domain = "gitlab.postmarketos.org";
     owner = "postmarketOS";
     repo = "mobile-config-firefox";
-    rev = "5.4.1";
-    hash = "sha256-MyhGl1gIjDtNUMLoHz15l5RaJWDcTeBgZl0Gb8WHcUg=";
+    rev = "5.5.1";
+    hash = "sha256-kIMeVKUI8/MdCJIkBlcYYEUnN7+ciDpKuReAeKkn8VY=";
   };
   mobileConfigDir = runCommand "mobile-config-firefox" { } ''
     mkdir -p $out
