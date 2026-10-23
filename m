From: "coolcuber" <rpgeorg@clemson.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 095/100] toybox: add maintainer
Date: Fri, 23 Oct 2026 07:24:52 +0000
Message-ID: <577695.patch.d273fcb1f6f3@nixpkgs.nixlore.dev>
In-Reply-To: <577695@nixpkgs.nixlore.dev>
References: <577695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577695/commits/d273fcb1f6f3c1f1cb78e5f73016d8e9775777e0
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/to/toybox/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/to/toybox/package.nix b/pkgs/by-name/to/toybox/package.nix
index 23ed817bafeb..9d9934c03e6d 100644
--- a/pkgs/by-name/to/toybox/package.nix
+++ b/pkgs/by-name/to/toybox/package.nix
@@ -94,7 +94,10 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://landley.net/toybox/";
     license = lib.licenses.bsd0;
     platforms = with lib.platforms; linux ++ darwin ++ freebsd;
-    maintainers = with lib.maintainers; [ hhm ];
+    maintainers = with lib.maintainers; [
+      hhm
+      coolcuber
+    ];
     priority = 10;
   };
 })
