From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openocd-adi: 0.12.0-1.3.1-2 -> 0.12.0-1.4.0
Date: Wed, 29 Jul 2026 17:38:48 +0000
Message-ID: <547155.patch.ecb3f923f1ac@nixpkgs.nixlore.dev>
In-Reply-To: <547155@nixpkgs.nixlore.dev>
References: <547155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547155/commits/ecb3f923f1ac731319c378e18bdb3cc40fcda9ba
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
