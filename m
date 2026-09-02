From: "yvnth" <yashupress@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] firefox-devedition: add yvnth as maintainer
Date: Wed, 02 Sep 2026 18:00:07 +0000
Message-ID: <559220.patch.adc444fba97f@nixpkgs.nixlore.dev>
In-Reply-To: <559220@nixpkgs.nixlore.dev>
References: <559220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559220/commits/adc444fba97fcc4653f57a04e837d62a29e0a88c
X-GitHub-Login: yvnth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/browsers/firefox/packages/firefox-devedition.nix  | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/networking/browsers/firefox/packages/firefox-devedition.nix b/pkgs/applications/networking/browsers/firefox/packages/firefox-devedition.nix
index 449995dd3620..85ba4afc3838 100644
--- a/pkgs/applications/networking/browsers/firefox/packages/firefox-devedition.nix
+++ b/pkgs/applications/networking/browsers/firefox/packages/firefox-devedition.nix
@@ -35,6 +35,7 @@ buildMozillaMach rec {
     maintainers = with lib.maintainers; [
       jopejoe1
       rhendric
+      yvnth
     ];
     platforms = lib.platforms.unix;
     broken = stdenv.buildPlatform.is32bit;
