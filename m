From: "Oleksii Filonenko" <github@brightone.cloud>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] swipeaerospace: 0.3.0 -> 0.3.1
Date: Wed, 03 Jun 2026 13:36:49 +0000
Message-ID: <527567.patch.39405122ac15@nixpkgs.nixlore.dev>
In-Reply-To: <527567@nixpkgs.nixlore.dev>
References: <527567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527567/commits/39405122ac15e7372ed6685bda3bc8fd9552dd3a
X-GitHub-Login: kinnrai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sw/swipeaerospace/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sw/swipeaerospace/package.nix b/pkgs/by-name/sw/swipeaerospace/package.nix
index 8638539a9cc5..9566311cf313 100644
--- a/pkgs/by-name/sw/swipeaerospace/package.nix
+++ b/pkgs/by-name/sw/swipeaerospace/package.nix
@@ -85,7 +85,7 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "swipeaerospace";
-  version = "0.3.0";
+  version = "0.3.1";
 
   strictDeps = true;
   __structuredAttrs = true;
@@ -93,8 +93,8 @@ stdenv.mkDerivation (finalAttrs: {
   src = fetchFromGitHub {
     owner = "MediosZ";
     repo = "SwipeAeroSpace";
-    tag = finalAttrs.version;
-    hash = "sha256-wm2fx0co7oETr8CDV4ie0rjZylUrWB/j4r9D/wwnSso=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-468QGWjbRtA9Fml6jjeJZBTCUEp227cQPckqwyLK0dM=";
   };
 
   # Keep SettingsView unchanged, but open it through a regular WindowGroup.
