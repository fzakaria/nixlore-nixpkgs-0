From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rocksndiamonds: 4.4.2.2 -> 4.4.2.4
Date: Tue, 14 Jul 2026 15:45:47 +0000
Message-ID: <541846.patch.54a723425076@nixpkgs.nixlore.dev>
In-Reply-To: <541846@nixpkgs.nixlore.dev>
References: <541846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541846/commits/54a7234250767692bd742afc9d873354957f9256
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ro/rocksndiamonds/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ro/rocksndiamonds/package.nix b/pkgs/by-name/ro/rocksndiamonds/package.nix
index 5701d57930e2..dc0ec2f80aa2 100644
--- a/pkgs/by-name/ro/rocksndiamonds/package.nix
+++ b/pkgs/by-name/ro/rocksndiamonds/package.nix
@@ -13,11 +13,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "rocksndiamonds";
-  version = "4.4.2.2";
+  version = "4.4.2.4";
 
   src = fetchurl {
     url = "https://www.artsoft.org/RELEASES/linux/rocksndiamonds/rocksndiamonds-${finalAttrs.version}-linux.tar.gz";
-    hash = "sha256-S6sjyykHdefJt6vXMw0TIqL0O0BOT8OhcqNCglBpsDM=";
+    hash = "sha256-WevciYWSORmj88186y6aBzyltHVf/aD5CPS/SYvGH5k=";
   };
 
   desktopItems = [
