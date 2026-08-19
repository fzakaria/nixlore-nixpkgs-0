From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 026/100] openocd-adi: 0.12.0-1.3.1-2 -> 0.12.0-1.4.0
Date: Wed, 19 Aug 2026 00:02:33 +0000
Message-ID: <554120.patch.4093de37d692@nixpkgs.nixlore.dev>
In-Reply-To: <554120@nixpkgs.nixlore.dev>
References: <554120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554120/commits/4093de37d692c0bdf1ddf1c3b5e92d69e533c167
X-GitHub-Login: isolatedwebappdev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit ecb3f923f1ac731319c378e18bdb3cc40fcda9ba)
---
 pkgs/by-name/op/openocd-adi/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/op/openocd-adi/package.nix b/pkgs/by-name/op/openocd-adi/package.nix
index c57cae0e0995..0399be366d7d 100644
--- a/pkgs/by-name/op/openocd-adi/package.nix
+++ b/pkgs/by-name/op/openocd-adi/package.nix
@@ -8,12 +8,12 @@
 openocd.overrideAttrs (
   finalAttrs: old: {
     pname = "openocd-adi";
-    version = "0.12.0-1.3.1-2";
+    version = "0.12.0-1.4.0";
     src = fetchFromGitHub {
       owner = "analogdevicesinc";
       repo = "openocd";
       tag = finalAttrs.version;
-      hash = "sha256-MqpVZN6+kcu1bspwcCDOnydQ5tC+MtO4D35KmQFRm1o=";
+      hash = "sha256-R8z5c7FpjqBpugQuY0TV1MQTv7Y8DQWe52NZP0qdfzM=";
       # openocd disables the vendored libraries that use submodules and replaces them with nix versions.
       # this works out as one of the submodule sources seems to be flakey.
       fetchSubmodules = false;
