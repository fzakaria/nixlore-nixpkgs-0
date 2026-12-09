From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] firefox-esr-153-unwrapped: 153.8.0esr -> 153.9.0esr
Date: Wed, 09 Dec 2026 09:48:14 +0000
Message-ID: <599772.patch.7670530ba804@nixpkgs.nixlore.dev>
In-Reply-To: <599772@nixpkgs.nixlore.dev>
References: <599772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599772/commits/7670530ba804cefb3a666864499d0218a7531e00
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261209094814.mrJ3yJaUot467IudMbClp2eTNMZmGK15elxpzAPqZTM@z>

https://www.firefox.com/en-US/firefox/153.9.0/releasenotes/

(cherry picked from commit 55402f7b13ec7d2fff8c4150aca0baf684ca3e54)
---
 .../networking/browsers/firefox/packages/firefox-esr-153.nix  | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/browsers/firefox/packages/firefox-esr-153.nix b/pkgs/applications/networking/browsers/firefox/packages/firefox-esr-153.nix
index c4914e9523f8..b12335fd01ad 100644
--- a/pkgs/applications/networking/browsers/firefox/packages/firefox-esr-153.nix
+++ b/pkgs/applications/networking/browsers/firefox/packages/firefox-esr-153.nix
@@ -8,11 +8,11 @@
 
 buildMozillaMach rec {
   pname = "firefox";
-  version = "153.8.0esr";
+  version = "153.9.0esr";
   applicationName = "Firefox ESR";
   src = fetchurl {
     url = "mirror://mozilla/firefox/releases/${version}/source/firefox-${version}.source.tar.xz";
-    sha512 = "b6991b55e4a0bff7320ac5f3db1330ce63e274a9f77c6e7e623713ec05aca8d7433a9acdf3f6e12aa1b2878cd2d2b81e6fe78100a68a5384a2f327e8de5a02ce";
+    sha512 = "fbb4216481440e9c3ba390c3ca1522d751dfafade5e7c3befcf61a569fe0c7b7563b65d7cb94d817f88b781bc08d7b891d1ffba6f562beee083897c9c5317a23";
   };
 
   meta = {
