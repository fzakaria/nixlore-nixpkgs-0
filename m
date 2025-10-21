From: "matthiasdotsh" <git@matthias.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] adguardhome: 0.107.65 -> 0.107.67
Date: Tue, 21 Oct 2025 20:53:04 +0000
Message-ID: <454342.patch.dade0b2ef49e@nixpkgs.nixlore.dev>
In-Reply-To: <454342@nixpkgs.nixlore.dev>
References: <454342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454342/commits/dade0b2ef49e2815c81ef241bee40df45b157437
X-GitHub-Login: matthiasdotsh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ad/adguardhome/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ad/adguardhome/package.nix b/pkgs/by-name/ad/adguardhome/package.nix
index 9df89eb8fc84..5be60ddc21ca 100644
--- a/pkgs/by-name/ad/adguardhome/package.nix
+++ b/pkgs/by-name/ad/adguardhome/package.nix
@@ -9,15 +9,15 @@
 
 buildGoModule (finalAttrs: {
   pname = "adguardhome";
-  version = "0.107.65";
+  version = "0.107.67";
   src = fetchFromGitHub {
     owner = "AdguardTeam";
     repo = "AdGuardHome";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-OOW77CJRR5vi5jHFOCyF/OyCXaQdTgEc8xZKPcF9vQE=";
+    hash = "sha256-6njbIn4uX+80qA7lHM44PEcyr9J5/UZ4si/e3Xw6pc4=";
   };
 
-  vendorHash = "sha256-spBMVSZhiM0R5tf8dhZD+N4ucFZ9Wno9Y+BhZMdzQRM=";
+  vendorHash = "sha256-M0QqBWeNAlf/BxCJMx+NqvxbIhcBBundI1QakTb9Ojw=";
 
   dashboard = buildNpmPackage {
     inherit (finalAttrs) src;
