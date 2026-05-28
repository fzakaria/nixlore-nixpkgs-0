From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] python3Packages.playwrightcapture: 1.36.2 -> 1.39.12
Date: Thu, 28 May 2026 20:07:13 +0000
Message-ID: <525330.patch.f41f5da25b81@nixpkgs.nixlore.dev>
In-Reply-To: <525330@nixpkgs.nixlore.dev>
References: <525330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525330/commits/f41f5da25b819abf3ed0bed0a0e5e497a5f2b636
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/Lookyloo/PlaywrightCapture/releases/tag/v1.39.12
---
 .../python-modules/playwrightcapture/default.nix     | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/playwrightcapture/default.nix b/pkgs/development/python-modules/playwrightcapture/default.nix
index 00823daa9188..ad55a96b3d7e 100644
--- a/pkgs/development/python-modules/playwrightcapture/default.nix
+++ b/pkgs/development/python-modules/playwrightcapture/default.nix
@@ -7,12 +7,14 @@
   dateparser,
   dnspython,
   fetchFromGitHub,
+  lookyloo-models,
   orjson,
   playwright-stealth,
   playwright,
   poetry-core,
-  puremagic,
+  pure-magic-rs,
   pydub,
+  pyfaup-rs,
   pytz,
   requests,
   rfc3161-client,
@@ -24,14 +26,14 @@
 
 buildPythonPackage rec {
   pname = "playwrightcapture";
-  version = "1.36.2";
+  version = "1.39.12";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Lookyloo";
     repo = "PlaywrightCapture";
     tag = "v${version}";
-    hash = "sha256-/lXoubcwV/Lt/qg17BhMM6p+0XUgAe2pMtowobs3MA8=";
+    hash = "sha256-k+mzrgw4BvTGmjp/j521BQKwnaHrcNrr/9U2mgzsf8E=";
   };
 
   pythonRelaxDeps = [
@@ -52,10 +54,12 @@ buildPythonPackage rec {
     beautifulsoup4
     dateparser
     dnspython
+    lookyloo-models
     orjson
     playwright
     playwright-stealth
-    puremagic
+    pure-magic-rs
+    pyfaup-rs
     pytz
     requests
     rfc3161-client
