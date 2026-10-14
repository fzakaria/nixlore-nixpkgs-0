From: "Ryan Hendrickson" <ryan.hendrickson@alum.mit.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] firefox-devedition-unwrapped: 158.0b1 -> 159.0b1
Date: Wed, 14 Oct 2026 03:53:13 +0000
Message-ID: <573872.patch.44c2e923018e@nixpkgs.nixlore.dev>
In-Reply-To: <573872@nixpkgs.nixlore.dev>
References: <573872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573872/commits/44c2e923018e6398ad20bc01340370e5a016fcf0
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 63caacf8b3953fe598eeda356c2bc3b275ed0d4a)
---
 .../browsers/firefox/packages/firefox-devedition.nix          | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/browsers/firefox/packages/firefox-devedition.nix b/pkgs/applications/networking/browsers/firefox/packages/firefox-devedition.nix
index fdc27ce97fb1..cc63a5b79886 100644
--- a/pkgs/applications/networking/browsers/firefox/packages/firefox-devedition.nix
+++ b/pkgs/applications/networking/browsers/firefox/packages/firefox-devedition.nix
@@ -10,13 +10,13 @@
 buildMozillaMach rec {
   pname = "firefox-devedition";
   binaryName = "firefox-devedition";
-  version = "158.0b1";
+  version = "159.0b1";
   applicationName = "Firefox Developer Edition";
   requireSigning = false;
   branding = "browser/branding/aurora";
   src = fetchurl {
     url = "mirror://mozilla/devedition/releases/${version}/source/firefox-${version}.source.tar.xz";
-    sha512 = "0780e3f58d8dd3f51863aa5b3abffed59a85ad693f9a15e59de0d7cb926f69aeefa35d68bddcfeb88d148288e7ac5cf03ddb3b33b254db0e781cad07634cac16";
+    sha512 = "ed21e4789376874e5937b57075005c1c19e7e31a86cac1246ce0871d3833385795318e1d1e02caaef5088d3589697bd4fa5e10ae216faebc0e19303e92783443";
   };
 
   # buildMozillaMach sets MOZ_APP_REMOTINGNAME during configuration, but
