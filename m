From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xlockmore: 5.89 -> 5.91
Date: Tue, 27 Oct 2026 00:46:36 +0000
Message-ID: <579465.patch.4f1ddb472649@nixpkgs.nixlore.dev>
In-Reply-To: <579465@nixpkgs.nixlore.dev>
References: <579465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579465/commits/4f1ddb472649c693666ac5668aff96fdeaadec6d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xl/xlockmore/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/xl/xlockmore/package.nix b/pkgs/by-name/xl/xlockmore/package.nix
index 8b010d55f72c..1bb3b91a57f2 100644
--- a/pkgs/by-name/xl/xlockmore/package.nix
+++ b/pkgs/by-name/xl/xlockmore/package.nix
@@ -13,11 +13,11 @@
 
 stdenv.mkDerivation rec {
   pname = "xlockmore";
-  version = "5.89";
+  version = "5.91";
 
   src = fetchurl {
     url = "http://sillycycle.com/xlock/xlockmore-${version}.tar.xz";
-    sha256 = "sha256-UlWXrKCgZIZ5i+kltvBBRrtZVkMkhpD0WAe2+joN7V0=";
+    sha256 = "sha256-JB6oEKxxlXeDkzMCNXPO8y6crryJpjouSALpb1XuYhE=";
     curlOpts = "--user-agent 'Mozilla/5.0'";
   };
 
