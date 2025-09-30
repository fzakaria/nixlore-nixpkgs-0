From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 31/61] gst_all_1: use default SDK on Darwin (14.4)
Date: Tue, 30 Sep 2025 01:45:17 +0000
Message-ID: <447364.patch.4c07c99f2b30@nixpkgs.nixlore.dev>
In-Reply-To: <447364@nixpkgs.nixlore.dev>
References: <447364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447364/commits/4c07c99f2b30aecbe150d6af3a948ce09c867f5b
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/gstreamer/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/gstreamer/default.nix b/pkgs/development/libraries/gstreamer/default.nix
index 760ec0610dee..a33b23e18275 100644
--- a/pkgs/development/libraries/gstreamer/default.nix
+++ b/pkgs/development/libraries/gstreamer/default.nix
@@ -4,11 +4,11 @@
   callPackage,
   ipu6ep-camera-hal,
   ipu6epmtl-camera-hal,
-  apple-sdk_13,
+  apple-sdk,
 }:
 
 let
-  apple-sdk_gstreamer = apple-sdk_13;
+  apple-sdk_gstreamer = apple-sdk;
 in
 {
   inherit apple-sdk_gstreamer;
