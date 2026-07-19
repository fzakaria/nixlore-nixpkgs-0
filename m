From: "Andrew Zah" <zah@andrewzah.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] xz: add andrewzah as maintainer
Date: Sun, 19 Jul 2026 03:40:17 +0000
Message-ID: <543408.patch.1637a80ddfdd@nixpkgs.nixlore.dev>
In-Reply-To: <543408@nixpkgs.nixlore.dev>
References: <543408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543408/commits/1637a80ddfdd25126af6c883b5eb53629df14027
X-GitHub-Login: andrewzah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xz/xz/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/xz/xz/package.nix b/pkgs/by-name/xz/xz/package.nix
index d57a98eb4e20..371962669c56 100644
--- a/pkgs/by-name/xz/xz/package.nix
+++ b/pkgs/by-name/xz/xz/package.nix
@@ -94,6 +94,7 @@ stdenv.mkDerivation (finalAttrs: {
       create 30 % smaller output than gzip and 15 % smaller output than
       bzip2.
     '';
+    maintainers = with lib.maintainers; [ andrewzah ];
     license = with lib.licenses; [
       gpl2Plus
       lgpl21Plus
