From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] firefox-devedition-unwrapped: 161.0b1 -> 161.0b2
Date: Thu, 12 Nov 2026 23:52:10 +0000
Message-ID: <587427.patch.55dea3a74d61@nixpkgs.nixlore.dev>
In-Reply-To: <587427@nixpkgs.nixlore.dev>
References: <587427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587427/commits/55dea3a74d618950fbde36dea380010e8239a1d5
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit dba7e0ccfa3aadab21f913086da265cf98131177)
---
 .../browsers/firefox/packages/firefox-devedition.nix          | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/browsers/firefox/packages/firefox-devedition.nix b/pkgs/applications/networking/browsers/firefox/packages/firefox-devedition.nix
index 25ed3278bd3f..663b5c6f89af 100644
--- a/pkgs/applications/networking/browsers/firefox/packages/firefox-devedition.nix
+++ b/pkgs/applications/networking/browsers/firefox/packages/firefox-devedition.nix
@@ -10,13 +10,13 @@
 buildMozillaMach rec {
   pname = "firefox-devedition";
   binaryName = "firefox-devedition";
-  version = "161.0b1";
+  version = "161.0b2";
   applicationName = "Firefox Developer Edition";
   requireSigning = false;
   branding = "browser/branding/aurora";
   src = fetchurl {
     url = "mirror://mozilla/devedition/releases/${version}/source/firefox-${version}.source.tar.xz";
-    sha512 = "e89f5af6ee0544dc0ef1d5422b60637e1aa74a6233965595a8652e5abe8c97cec1b6b5cb32d2016b7cf6e6b5a4da38982eef9056f83cdf364536a61777e16538";
+    sha512 = "b0ec25cb5b93f3a9070320601b28f1b223c0295847341ed973f725b9421ef303f53c32e60cf9eba40d870221056f7a640b463645d0af0028009e9c5a69d91465";
   };
 
   # buildMozillaMach sets MOZ_APP_REMOTINGNAME during configuration, but
