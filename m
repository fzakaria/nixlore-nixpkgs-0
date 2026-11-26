From: "aaravrav" <37036762+aaravrav@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] hailo8-firmware: drop ellipsis
Date: Thu, 26 Nov 2026 08:31:35 +0000
Message-ID: <593490.patch.1a9063823a6c@nixpkgs.nixlore.dev>
In-Reply-To: <593490@nixpkgs.nixlore.dev>
References: <593490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593490/commits/1a9063823a6c3f81ab9134f42ff8ccd426b209c2
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 5ae386fe950295251894f5924627b5f9ba0351f5)
---
 pkgs/by-name/ha/hailo8-firmware/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/ha/hailo8-firmware/package.nix b/pkgs/by-name/ha/hailo8-firmware/package.nix
index a5bf99ec5273..5dd283acbf46 100644
--- a/pkgs/by-name/ha/hailo8-firmware/package.nix
+++ b/pkgs/by-name/ha/hailo8-firmware/package.nix
@@ -3,7 +3,6 @@
   stdenvNoCC,
   fetchurl,
   linuxPackages,
-  ...
 }:
 
 stdenvNoCC.mkDerivation (finalAttrs: {
