From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] firefox-esr-153-unwrapped: 153.7.0esr -> 153.8.0esr
Date: Mon, 23 Nov 2026 23:21:30 +0000
Message-ID: <592322.patch.e15fe15d8ab8@nixpkgs.nixlore.dev>
In-Reply-To: <592322@nixpkgs.nixlore.dev>
References: <592322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592322/commits/e15fe15d8ab8db3b1e18fddbe660820898727c6c
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://www.firefox.com/en-US/firefox/153.8.0/releasenotes/
---
 .../networking/browsers/firefox/packages/firefox-esr-153.nix  | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/browsers/firefox/packages/firefox-esr-153.nix b/pkgs/applications/networking/browsers/firefox/packages/firefox-esr-153.nix
index c8cae8c6fda7..83eb2fda98f0 100644
--- a/pkgs/applications/networking/browsers/firefox/packages/firefox-esr-153.nix
+++ b/pkgs/applications/networking/browsers/firefox/packages/firefox-esr-153.nix
@@ -8,11 +8,11 @@
 
 buildMozillaMach rec {
   pname = "firefox";
-  version = "153.7.0esr";
+  version = "153.8.0esr";
   applicationName = "Firefox ESR";
   src = fetchurl {
     url = "mirror://mozilla/firefox/releases/${version}/source/firefox-${version}.source.tar.xz";
-    sha512 = "40eaa7892b910d1b50f6eb534a58e2c191067af160b33691c7c6925b81217f376d39da8ef5137720cf16a6d88b8de951ac986cfb71cfaddc9dd067ee72dca0d3";
+    sha512 = "b6991b55e4a0bff7320ac5f3db1330ce63e274a9f77c6e7e623713ec05aca8d7433a9acdf3f6e12aa1b2878cd2d2b81e6fe78100a68a5384a2f327e8de5a02ce";
   };
 
   meta = {
