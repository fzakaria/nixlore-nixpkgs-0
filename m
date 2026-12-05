From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] civicrm: 6.20.1 -> 6.21.0
Date: Sat, 05 Dec 2026 02:57:52 +0000
Message-ID: <597772.patch.47edb7021872@nixpkgs.nixlore.dev>
In-Reply-To: <597772@nixpkgs.nixlore.dev>
References: <597772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597772/commits/47edb7021872579d1c7cbee9c7b7530b6a6dd298
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ci/civicrm/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ci/civicrm/package.nix b/pkgs/by-name/ci/civicrm/package.nix
index 7a240d0798e6..7cec0569e951 100644
--- a/pkgs/by-name/ci/civicrm/package.nix
+++ b/pkgs/by-name/ci/civicrm/package.nix
@@ -6,7 +6,7 @@
 }:
 php.buildComposerProject2 (finalAttrs: {
   pname = "civicrm-core";
-  version = "6.20.1";
+  version = "6.21.0";
   __structuredAttrs = true;
   strictDeps = true;
   dontUnpack = false;
@@ -15,10 +15,10 @@ php.buildComposerProject2 (finalAttrs: {
     owner = "civicrm";
     repo = "civicrm-core";
     tag = finalAttrs.version;
-    hash = "sha256-AaKnOxOxbLIkh/EdQTHRqHAI9AHKpN1tO+ZmBYASF1g=";
+    hash = "sha256-RpSs5+bf2JqRC4BhxVYDVVKCYfatpfMsNGPlB+/afxo=";
   };
 
-  vendorHash = "sha256-/EQPRGwGOscELXTaelfgo7WjdUuiQ+k4VNqwBb/orzQ=";
+  vendorHash = "sha256-3U8GFvyAKyguBs8OivNaCfAAeuC9gvn9GlJuSgDH0vY=";
 
   installPhase = ''
     runHook preInstall
