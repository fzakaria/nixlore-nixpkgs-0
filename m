From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] karing: 1.2.12.1505 -> 1.2.13.1600
Date: Sat, 31 Jan 2026 22:38:54 +0000
Message-ID: <485758.patch.5f9f8d1deb76@nixpkgs.nixlore.dev>
In-Reply-To: <485758@nixpkgs.nixlore.dev>
References: <485758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485758/commits/5f9f8d1deb769ae26c2d94c1c3298db35fc99191
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ka/karing/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ka/karing/package.nix b/pkgs/by-name/ka/karing/package.nix
index 5d88cde4a858..dffeef1faed6 100644
--- a/pkgs/by-name/ka/karing/package.nix
+++ b/pkgs/by-name/ka/karing/package.nix
@@ -24,11 +24,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "karing";
-  version = "1.2.12.1505";
+  version = "1.2.13.1600";
 
   src = fetchurl {
     url = "https://github.com/KaringX/karing/releases/download/v${finalAttrs.version}/karing_${finalAttrs.version}_linux_amd64.deb";
-    hash = "sha256-Kli4aNupnNiWqFXo2su/M7emZvsTODlsj9psZyGc7/Q=";
+    hash = "sha256-K62sQChCKCSEWM3BWXU1xxX9TjP+bwlng3rTcOc9S28=";
   };
 
   nativeBuildInputs = [
