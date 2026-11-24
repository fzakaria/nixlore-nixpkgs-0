From: "aaravrav" <37036762+aaravrav@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] hailo8-firmware: drop ellipsis
Date: Tue, 24 Nov 2026 17:33:47 +0000
Message-ID: <592652.patch.5ae386fe9502@nixpkgs.nixlore.dev>
In-Reply-To: <592652@nixpkgs.nixlore.dev>
References: <592652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592652/commits/5ae386fe950295251894f5924627b5f9ba0351f5
X-GitHub-Login: aaravrav
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
