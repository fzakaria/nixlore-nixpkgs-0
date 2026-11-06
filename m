From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nitrokey-udev-rules: 1.1.0 -> 1.1.1
Date: Fri, 06 Nov 2026 19:58:32 +0000
Message-ID: <584140.patch.318c1f3c1a9d@nixpkgs.nixlore.dev>
In-Reply-To: <584140@nixpkgs.nixlore.dev>
References: <584140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584140/commits/318c1f3c1a9d51a0b077ee32a9bdf60ede0a6a43
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ni/nitrokey-udev-rules/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ni/nitrokey-udev-rules/package.nix b/pkgs/by-name/ni/nitrokey-udev-rules/package.nix
index 5bb74b7f114d..75411eab326a 100644
--- a/pkgs/by-name/ni/nitrokey-udev-rules/package.nix
+++ b/pkgs/by-name/ni/nitrokey-udev-rules/package.nix
@@ -8,13 +8,13 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "nitrokey-udev-rules";
-  version = "1.1.0";
+  version = "1.1.1";
 
   src = fetchFromGitHub {
     owner = "Nitrokey";
     repo = "nitrokey-udev-rules";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-LKpd6O9suAc2+FFgpuyTClEgL/JiZiokH3DV8P3C7Aw=";
+    hash = "sha256-e++vva7Y+1zjzRznzFjemm94CMTHQBne94FGRZlvn8Q=";
   };
 
   nativeBuildInputs = [
