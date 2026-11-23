From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lis: 2.1.20 -> 2.1.24
Date: Mon, 23 Nov 2026 13:54:32 +0000
Message-ID: <592134.patch.572c3ef337f2@nixpkgs.nixlore.dev>
In-Reply-To: <592134@nixpkgs.nixlore.dev>
References: <592134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592134/commits/572c3ef337f26eb92224997cb2229274e7f8e334
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/lis/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/lis/package.nix b/pkgs/by-name/li/lis/package.nix
index 85d1de909426..16f1498b2c9d 100644
--- a/pkgs/by-name/li/lis/package.nix
+++ b/pkgs/by-name/li/lis/package.nix
@@ -6,11 +6,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "lis";
-  version = "2.1.20";
+  version = "2.1.24";
 
   src = fetchzip {
     url = "https://www.ssisc.org/lis/dl/lis-${finalAttrs.version}.zip";
-    hash = "sha256-Odq+pTlBya52FZ6ro8ZFBTzVMXkAA0GmgRW2W1JAGh8=";
+    hash = "sha256-JFiMZjeov/4tbl2Gaiz2ibrP2jAdXicLdQ548wsgvkg=";
   };
 
   enableParallelBuilding = true;
