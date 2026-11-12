From: "Ryan Hendrickson" <ryan.hendrickson@alum.mit.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] firefox-devedition-unwrapped: 160.0b1 -> 161.0b1
Date: Thu, 12 Nov 2026 02:41:45 +0000
Message-ID: <586995.patch.8967973d645b@nixpkgs.nixlore.dev>
In-Reply-To: <586995@nixpkgs.nixlore.dev>
References: <586995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586995/commits/8967973d645b063d63f7b8b0e3b6dce89e330601
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 2327d084ef17ce60e06d135bdf3fdf1eabefcb8f)
---
 .../browsers/firefox/packages/firefox-devedition.nix          | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/browsers/firefox/packages/firefox-devedition.nix b/pkgs/applications/networking/browsers/firefox/packages/firefox-devedition.nix
index 255bcf8b1f5e..25ed3278bd3f 100644
--- a/pkgs/applications/networking/browsers/firefox/packages/firefox-devedition.nix
+++ b/pkgs/applications/networking/browsers/firefox/packages/firefox-devedition.nix
@@ -10,13 +10,13 @@
 buildMozillaMach rec {
   pname = "firefox-devedition";
   binaryName = "firefox-devedition";
-  version = "160.0b1";
+  version = "161.0b1";
   applicationName = "Firefox Developer Edition";
   requireSigning = false;
   branding = "browser/branding/aurora";
   src = fetchurl {
     url = "mirror://mozilla/devedition/releases/${version}/source/firefox-${version}.source.tar.xz";
-    sha512 = "3d156efc2a76543f11e7fd554bc2cd50916faaa705181f936347ee5a18b09013186002b002dba623d0fc03e2853069a956eaf000363bc5d32eca69b08bf67b27";
+    sha512 = "e89f5af6ee0544dc0ef1d5422b60637e1aa74a6233965595a8652e5abe8c97cec1b6b5cb32d2016b7cf6e6b5a4da38982eef9056f83cdf364536a61777e16538";
   };
 
   # buildMozillaMach sets MOZ_APP_REMOTINGNAME during configuration, but
