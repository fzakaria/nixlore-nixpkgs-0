From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] civicrm: 6.20.0 -> 6.20.1
Date: Wed, 25 Nov 2026 06:18:06 +0000
Message-ID: <592851.patch.dfb5405ee71b@nixpkgs.nixlore.dev>
In-Reply-To: <592851@nixpkgs.nixlore.dev>
References: <592851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592851/commits/dfb5405ee71b461d0e8d3edcfb135e35e67c11c0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ci/civicrm/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ci/civicrm/package.nix b/pkgs/by-name/ci/civicrm/package.nix
index 2707c3b1c665..7a240d0798e6 100644
--- a/pkgs/by-name/ci/civicrm/package.nix
+++ b/pkgs/by-name/ci/civicrm/package.nix
@@ -6,7 +6,7 @@
 }:
 php.buildComposerProject2 (finalAttrs: {
   pname = "civicrm-core";
-  version = "6.20.0";
+  version = "6.20.1";
   __structuredAttrs = true;
   strictDeps = true;
   dontUnpack = false;
@@ -15,10 +15,10 @@ php.buildComposerProject2 (finalAttrs: {
     owner = "civicrm";
     repo = "civicrm-core";
     tag = finalAttrs.version;
-    hash = "sha256-fSDIW1a5nnWPgOyIDmz3Erw1Kbpn1J/oHMQOu5s8zgs=";
+    hash = "sha256-AaKnOxOxbLIkh/EdQTHRqHAI9AHKpN1tO+ZmBYASF1g=";
   };
 
-  vendorHash = "sha256-dttDu0IwtswtRvPugPPK5hCz/B59W0tuv8M4bYWTa8E=";
+  vendorHash = "sha256-/EQPRGwGOscELXTaelfgo7WjdUuiQ+k4VNqwBb/orzQ=";
 
   installPhase = ''
     runHook preInstall
