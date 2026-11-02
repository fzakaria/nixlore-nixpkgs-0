From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openttd-jgrpp: 0.73.4 -> 0.73.5
Date: Mon, 02 Nov 2026 00:51:28 +0000
Message-ID: <582034.patch.bacc52147ac4@nixpkgs.nixlore.dev>
In-Reply-To: <582034@nixpkgs.nixlore.dev>
References: <582034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582034/commits/bacc52147ac4356998a6df3328a6ff77b91ab0ff
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openttd-jgrpp/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/op/openttd-jgrpp/package.nix b/pkgs/by-name/op/openttd-jgrpp/package.nix
index d741fca0ee4c..f94fb845871f 100644
--- a/pkgs/by-name/op/openttd-jgrpp/package.nix
+++ b/pkgs/by-name/op/openttd-jgrpp/package.nix
@@ -7,13 +7,13 @@
 
 openttd.overrideAttrs (oldAttrs: rec {
   pname = "openttd-jgrpp";
-  version = "0.73.4";
+  version = "0.73.5";
 
   src = fetchFromGitHub {
     owner = "JGRennison";
     repo = "OpenTTD-patches";
     rev = "jgrpp-${version}";
-    hash = "sha256-9vHFDGT0d96jfTkIjYqE79Y/SgubuFkGSrystfWWhTE=";
+    hash = "sha256-V5o2hkk2QNXy6GcmV6nuVuBQQfHdRLZhrW35VEasuF8=";
   };
   patches = [ ];
 
