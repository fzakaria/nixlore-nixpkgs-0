From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] starlark: 0-unstable-2026-05-22 -> 0-unstable-2026-06-13
Date: Thu, 18 Jun 2026 20:42:15 +0000
Message-ID: <533101.patch.4edd0777b5d1@nixpkgs.nixlore.dev>
In-Reply-To: <533101@nixpkgs.nixlore.dev>
References: <533101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533101/commits/4edd0777b5d16c1c4e782d0cbdbc40c23764a552
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/starlark/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/st/starlark/package.nix b/pkgs/by-name/st/starlark/package.nix
index 57ca8a24f0a1..7887c9b2aea9 100644
--- a/pkgs/by-name/st/starlark/package.nix
+++ b/pkgs/by-name/st/starlark/package.nix
@@ -6,13 +6,13 @@
 }:
 buildGoModule {
   pname = "starlark";
-  version = "0-unstable-2026-05-22";
+  version = "0-unstable-2026-06-13";
 
   src = fetchFromGitHub {
     owner = "google";
     repo = "starlark-go";
-    rev = "ec58d4b459e2866ed51124596d888ed7aa4f90b8";
-    hash = "sha256-9H0TIp2CIGo5Rqld9Xvsg/uQmfswiUzSsu7vwazjcho=";
+    rev = "8ba36ccb83fb02b223182e27808a6d5d0636afb9";
+    hash = "sha256-TH97v0LZt2W/0P9jPuKBmBCa079o3FIcX2hHBidhC3Y=";
   };
 
   vendorHash = "sha256-Ejw5f5ulEcLHm4WYKatwA7FZ9lfdqZTOE3SdkaK6jYE=";
