From: "twoneis" <git@chpu.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sharkey: 2025.4.4 -> 2025.4.6
Date: Sun, 08 Mar 2026 23:31:43 +0000
Message-ID: <498066.patch.31e1e576ec5a@nixpkgs.nixlore.dev>
In-Reply-To: <498066@nixpkgs.nixlore.dev>
References: <498066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498066/commits/31e1e576ec5a207f2d508cccbfbee73d08e0d2c9
X-GitHub-Login: twoneis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://activitypub.software/TransFem-org/Sharkey/-/releases/2025.4.5
https://activitypub.software/TransFem-org/Sharkey/-/releases/2025.4.6
---
 pkgs/by-name/sh/sharkey/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sh/sharkey/package.nix b/pkgs/by-name/sh/sharkey/package.nix
index 5ed574bb3e29..899c6dc7224e 100644
--- a/pkgs/by-name/sh/sharkey/package.nix
+++ b/pkgs/by-name/sh/sharkey/package.nix
@@ -28,14 +28,14 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "sharkey";
-  version = "2025.4.4";
+  version = "2025.4.6";
 
   src = fetchFromGitLab {
     domain = "activitypub.software";
     owner = "TransFem-org";
     repo = "Sharkey";
     tag = finalAttrs.version;
-    hash = "sha256-h6FkjwJ+TI5NZmGYOl/+yNP7gyc7FKmpdkfXmgqxh/s=";
+    hash = "sha256-TtwlveTIjzDYpFR+F5c0If6E1D2E5MI9I2IoDIV0u7E=";
     fetchSubmodules = true;
   };
 
