From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.playwrightcapture: 1.40.8 -> 1.41.2
Date: Sat, 05 Sep 2026 09:15:41 +0000
Message-ID: <560143.patch.26f0681c9e93@nixpkgs.nixlore.dev>
In-Reply-To: <560143@nixpkgs.nixlore.dev>
References: <560143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560143/commits/26f0681c9e93c6d09649134a3226924bf1a880b1
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/Lookyloo/PlaywrightCapture/releases/tag/v1.41.2
---
 .../python-modules/playwrightcapture/default.nix         | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/playwrightcapture/default.nix b/pkgs/development/python-modules/playwrightcapture/default.nix
index 4678f17c3a9a..d82c8caaeacd 100644
--- a/pkgs/development/python-modules/playwrightcapture/default.nix
+++ b/pkgs/development/python-modules/playwrightcapture/default.nix
@@ -15,6 +15,7 @@
   pure-magic-rs,
   pydub,
   pyfaup-rs,
+  python-socks,
   pytz,
   requests,
   rfc3161-client,
@@ -26,22 +27,23 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "playwrightcapture";
-  version = "1.40.8";
+  version = "1.41.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Lookyloo";
     repo = "PlaywrightCapture";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-UWWHU0ePW8ThHbC1jumpYot8k/yZLeBou9nsIEbObEA=";
+    hash = "sha256-aHdYewNwEc063QYLpZXTrg28uPVuy6NMS3JLokuH30k=";
   };
 
   pythonRelaxDeps = [
-    "aiohttp"
     "aiohttp-socks"
+    "aiohttp"
     "beautifulsoup4"
     "orjson"
     "playwright"
+    "python-socks"
     "setuptools"
     "tzdata"
   ];
@@ -60,6 +62,7 @@ buildPythonPackage (finalAttrs: {
     playwright-stealth
     pure-magic-rs
     pyfaup-rs
+    python-socks
     pytz
     requests
     rfc3161-client
