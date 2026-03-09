From: "twoneis" <git@chpu.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sharkey: 2025.4.4 -> 2025.4.6
Date: Mon, 09 Mar 2026 19:21:46 +0000
Message-ID: <498317.patch.d5d8cd332ede@nixpkgs.nixlore.dev>
In-Reply-To: <498317@nixpkgs.nixlore.dev>
References: <498317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498317/commits/d5d8cd332edec1db8112b362b15b6c5d9d21190b
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://activitypub.software/TransFem-org/Sharkey/-/releases/2025.4.5
https://activitypub.software/TransFem-org/Sharkey/-/releases/2025.4.6
(cherry picked from commit 31e1e576ec5a207f2d508cccbfbee73d08e0d2c9)
---
 pkgs/by-name/sh/sharkey/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sh/sharkey/package.nix b/pkgs/by-name/sh/sharkey/package.nix
index efd59ed434db..1918c3e662a7 100644
--- a/pkgs/by-name/sh/sharkey/package.nix
+++ b/pkgs/by-name/sh/sharkey/package.nix
@@ -23,14 +23,14 @@
 }:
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
 
