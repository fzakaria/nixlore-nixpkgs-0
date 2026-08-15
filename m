From: "Grayson Tinker" <graysontinker@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rhash: add GraysonTinker as maintainer
Date: Sat, 15 Aug 2026 05:56:27 +0000
Message-ID: <552892.patch.4737d452caf1@nixpkgs.nixlore.dev>
In-Reply-To: <552892@nixpkgs.nixlore.dev>
References: <552892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552892/commits/4737d452caf13ae2270932b4ca1c4443e1325405
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit eadb67ba0ef2b4b629cb5ee2eeef4bad75a021d1)
---
 pkgs/by-name/rh/rhash/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/rh/rhash/package.nix b/pkgs/by-name/rh/rhash/package.nix
index adb2c682ce6d..9d5622740a45 100644
--- a/pkgs/by-name/rh/rhash/package.nix
+++ b/pkgs/by-name/rh/rhash/package.nix
@@ -50,6 +50,6 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Console utility and library for computing and verifying hash sums of files";
     license = lib.licenses.bsd0;
     platforms = lib.platforms.all;
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ graysontinker ];
   };
 })
