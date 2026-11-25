From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maltego: 4.14.0 -> 4.14.1
Date: Wed, 25 Nov 2026 12:58:02 +0000
Message-ID: <593054.patch.32e7bf18cb8b@nixpkgs.nixlore.dev>
In-Reply-To: <593054@nixpkgs.nixlore.dev>
References: <593054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593054/commits/32e7bf18cb8b3b93c9240b3f485ce752f4dde8a9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/maltego/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ma/maltego/package.nix b/pkgs/by-name/ma/maltego/package.nix
index 6d2b7fdb8b97..f18156083532 100644
--- a/pkgs/by-name/ma/maltego/package.nix
+++ b/pkgs/by-name/ma/maltego/package.nix
@@ -13,11 +13,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "maltego";
-  version = "4.14.0";
+  version = "4.14.1";
 
   src = fetchzip {
     url = "https://downloads.maltego.com/maltego-v4/linux/Maltego.v${finalAttrs.version}.linux.zip";
-    hash = "sha256-Ydc16UaBayKKRW+8eYvLiu04jaVRj3sUKyjJ1zjJFko=";
+    hash = "sha256-QL4YWEV9C1JTP35d1JmOUkkv2vNR+d1RCAtjX3GhfUI=";
   };
 
   postPatch = ''
