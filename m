From: "Ryan Hendrickson" <ryan.hendrickson@alum.mit.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] firefox-devedition-unwrapped: 161.0b2 -> 163.0b1
Date: Thu, 10 Dec 2026 20:10:59 +0000
Message-ID: <600481.patch.93cb288e4366@nixpkgs.nixlore.dev>
In-Reply-To: <600481@nixpkgs.nixlore.dev>
References: <600481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600481/commits/93cb288e4366d11fd03868c54e7f422e2a8611b0
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 7f391787069417a260b03dd6f95d6c4dc399815d)
---
 .../browsers/firefox/packages/firefox-devedition.nix          | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/browsers/firefox/packages/firefox-devedition.nix b/pkgs/applications/networking/browsers/firefox/packages/firefox-devedition.nix
index dc685a9bc861..442c55aec9c1 100644
--- a/pkgs/applications/networking/browsers/firefox/packages/firefox-devedition.nix
+++ b/pkgs/applications/networking/browsers/firefox/packages/firefox-devedition.nix
@@ -10,12 +10,12 @@
 (buildMozillaMach rec {
   pname = "firefox-devedition";
   binaryName = "firefox-devedition";
-  version = "161.0b2";
+  version = "163.0b1";
   applicationName = "Firefox Developer Edition";
   branding = "browser/branding/aurora";
   src = fetchurl {
     url = "mirror://mozilla/devedition/releases/${version}/source/firefox-${version}.source.tar.xz";
-    sha512 = "b0ec25cb5b93f3a9070320601b28f1b223c0295847341ed973f725b9421ef303f53c32e60cf9eba40d870221056f7a640b463645d0af0028009e9c5a69d91465";
+    sha512 = "1fd45843856b00a641307fa0be17974167a9537906f1ea8769a8c0352f5aa494aaabd27ff7976ad6e39ac263547bd20d1c89a628571da96611f918b48f006e70";
   };
 
   # buildMozillaMach sets MOZ_APP_REMOTINGNAME during configuration, but
