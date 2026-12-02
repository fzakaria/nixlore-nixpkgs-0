From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] firefox-unwrapped: 161.0 -> 161.0.1
Date: Wed, 02 Dec 2026 13:12:57 +0000
Message-ID: <596602.patch.29d37f32e549@nixpkgs.nixlore.dev>
In-Reply-To: <596602@nixpkgs.nixlore.dev>
References: <596602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596602/commits/29d37f32e5490cf7f5dc8c23a755b990e9383e82
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://www.firefox.com/en-US/firefox/161.0.1/releasenotes/

(cherry picked from commit a08f557a3b619e83cb2944c521264396e70779dc)
---
 .../networking/browsers/firefox/packages/firefox.nix          | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/browsers/firefox/packages/firefox.nix b/pkgs/applications/networking/browsers/firefox/packages/firefox.nix
index baca714edad1..6555261a00bb 100644
--- a/pkgs/applications/networking/browsers/firefox/packages/firefox.nix
+++ b/pkgs/applications/networking/browsers/firefox/packages/firefox.nix
@@ -9,10 +9,10 @@
 
 buildMozillaMach rec {
   pname = "firefox";
-  version = "161.0";
+  version = "161.0.1";
   src = fetchurl {
     url = "mirror://mozilla/firefox/releases/${version}/source/firefox-${version}.source.tar.xz";
-    sha512 = "d456b1cb9d514f5be90ec9b4104dc5545dfc3a4a8626e2d862fdc60b6e8c769abfb37045ffc7abd1f8afcdef4eecba67f7ab367d8496fbae374626abd756631d";
+    sha512 = "c0bef1c2784d2b735dd699146410db0a236a0ce8d7ae3da67bbed23b513454fd08c4354ce9c679101416461b3fc387fc5da3f2d7f9b7a485995025c391e508e7";
   };
 
   meta = {
