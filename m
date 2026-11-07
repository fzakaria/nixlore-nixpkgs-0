From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] toxiproxy: 2.12.0 -> 2.13.0
Date: Sat, 07 Nov 2026 16:42:41 +0000
Message-ID: <584566.patch.023d2e23fe6d@nixpkgs.nixlore.dev>
In-Reply-To: <584566@nixpkgs.nixlore.dev>
References: <584566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584566/commits/023d2e23fe6d706c65a4bf3129781d79cb913da6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/to/toxiproxy/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/to/toxiproxy/package.nix b/pkgs/by-name/to/toxiproxy/package.nix
index b4b151adfb72..c2a733bc2645 100644
--- a/pkgs/by-name/to/toxiproxy/package.nix
+++ b/pkgs/by-name/to/toxiproxy/package.nix
@@ -8,16 +8,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "toxiproxy";
-  version = "2.12.0";
+  version = "2.13.0";
 
   src = fetchFromGitHub {
     owner = "Shopify";
     repo = "toxiproxy";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-CqJr3h2n+fzN6Ves38H7fYXd5vlpDVfF3kg4Tr8ThPc=";
+    sha256 = "sha256-rIcvOvDpxL4KvsyyrB74gbVX6IRA6kZcYpki7QPSwcY=";
   };
 
-  vendorHash = "sha256-4nKWTjB9aV5ILgHVceV76Ip0byBxlEY5TTAQwNLvL2s=";
+  vendorHash = "sha256-5pEK9fljmJMy/Ii4GA6tqSLROL6yvJJ/wLVRhxBICpw=";
 
   excludedPackages = [ "test/e2e" ];
 
