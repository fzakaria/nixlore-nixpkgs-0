From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maltego: 4.11.1 -> 4.14.0
Date: Wed, 25 Feb 2026 00:48:58 +0000
Message-ID: <493862.patch.15941b32996f@nixpkgs.nixlore.dev>
In-Reply-To: <493862@nixpkgs.nixlore.dev>
References: <493862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493862/commits/15941b32996facd8d05f8c77b18db3ef9dc763e1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/maltego/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ma/maltego/package.nix b/pkgs/by-name/ma/maltego/package.nix
index cf349e7ef28a..6d2b7fdb8b97 100644
--- a/pkgs/by-name/ma/maltego/package.nix
+++ b/pkgs/by-name/ma/maltego/package.nix
@@ -13,11 +13,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "maltego";
-  version = "4.11.1";
+  version = "4.14.0";
 
   src = fetchzip {
     url = "https://downloads.maltego.com/maltego-v4/linux/Maltego.v${finalAttrs.version}.linux.zip";
-    hash = "sha256-9VDArX8fc4Orh5xCILX7n2teB6cRUABTkCYaStPoa80=";
+    hash = "sha256-Ydc16UaBayKKRW+8eYvLiu04jaVRj3sUKyjJ1zjJFko=";
   };
 
   postPatch = ''
