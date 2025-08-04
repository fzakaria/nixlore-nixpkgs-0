From: "06kellyjac" <dev@j-k.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] ladybird: add jk as a maintainer
Date: Mon, 04 Aug 2025 17:51:22 +0000
Message-ID: <430990.patch.d56b7b536094@nixpkgs.nixlore.dev>
In-Reply-To: <430990@nixpkgs.nixlore.dev>
References: <430990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430990/commits/d56b7b536094b1647ed0d0b31b6b286001595832
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/la/ladybird/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/la/ladybird/package.nix b/pkgs/by-name/la/ladybird/package.nix
index 2ff7b5b69461..52df089025ca 100644
--- a/pkgs/by-name/la/ladybird/package.nix
+++ b/pkgs/by-name/la/ladybird/package.nix
@@ -190,7 +190,10 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Browser using the SerenityOS LibWeb engine with a Qt or Cocoa GUI";
     homepage = "https://ladybird.org";
     license = lib.licenses.bsd2;
-    maintainers = with lib.maintainers; [ fgaz ];
+    maintainers = with lib.maintainers; [
+      fgaz
+      jk
+    ];
     platforms = [
       "x86_64-linux"
       "aarch64-linux"
