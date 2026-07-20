From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xlockmore: 5.88 -> 5.89
Date: Mon, 20 Jul 2026 00:41:56 +0000
Message-ID: <543663.patch.9a00fe275e64@nixpkgs.nixlore.dev>
In-Reply-To: <543663@nixpkgs.nixlore.dev>
References: <543663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543663/commits/9a00fe275e647724ab1859ce1a363a08e46316e0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xl/xlockmore/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/xl/xlockmore/package.nix b/pkgs/by-name/xl/xlockmore/package.nix
index 7dc1c970fb05..8b010d55f72c 100644
--- a/pkgs/by-name/xl/xlockmore/package.nix
+++ b/pkgs/by-name/xl/xlockmore/package.nix
@@ -13,11 +13,11 @@
 
 stdenv.mkDerivation rec {
   pname = "xlockmore";
-  version = "5.88";
+  version = "5.89";
 
   src = fetchurl {
     url = "http://sillycycle.com/xlock/xlockmore-${version}.tar.xz";
-    sha256 = "sha256-oioJDS8MlSXgsVw11wk7g9TRdYfz7crdHatcn39eB+E=";
+    sha256 = "sha256-UlWXrKCgZIZ5i+kltvBBRrtZVkMkhpD0WAe2+joN7V0=";
     curlOpts = "--user-agent 'Mozilla/5.0'";
   };
 
