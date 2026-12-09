From: "Bart Oostveen" <bart@bartoostveen.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] wordpress: 7.1.5 -> 7.2
Date: Wed, 09 Dec 2026 14:05:03 +0000
Message-ID: <599846.patch.22f4e713af9c@nixpkgs.nixlore.dev>
In-Reply-To: <599846@nixpkgs.nixlore.dev>
References: <599846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599846/commits/22f4e713af9cd235bcaf7dc4b452c1667647e1ce
X-GitHub-Login: bartoostveen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/web-apps/wordpress/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/servers/web-apps/wordpress/default.nix b/pkgs/servers/web-apps/wordpress/default.nix
index 936a13f0da4d..0f4c4bbd9688 100644
--- a/pkgs/servers/web-apps/wordpress/default.nix
+++ b/pkgs/servers/web-apps/wordpress/default.nix
@@ -1,6 +1,6 @@
 { callPackage }:
 builtins.mapAttrs (_: callPackage ./generic.nix) rec {
-  wordpress = wordpress_7_1;
+  wordpress = wordpress_7_2;
   wordpress_7_0 = {
     version = "7.0.9";
     hash = "sha256-eGvy/Hst+g4sxdeDOx42C/7DBNVrroQWJrW7mGPlrIw=";
