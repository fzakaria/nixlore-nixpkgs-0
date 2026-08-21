From: "Thomas" <thomas.erents@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] Darwin patch: Remove from main package.nix patches
Date: Fri, 21 Aug 2026 20:22:13 +0000
Message-ID: <555190.patch.fb9dbfc9b63f@nixpkgs.nixlore.dev>
In-Reply-To: <555190@nixpkgs.nixlore.dev>
References: <555190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555190/commits/fb9dbfc9b63f0c1c5ef475b6e3b89ecd63c2be79
X-GitHub-Login: thelolcoder2007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/zo/zotero/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/zo/zotero/package.nix b/pkgs/by-name/zo/zotero/package.nix
index c75460d36007..a5b6d81b4138 100644
--- a/pkgs/by-name/zo/zotero/package.nix
+++ b/pkgs/by-name/zo/zotero/package.nix
@@ -206,7 +206,6 @@ buildNpmPackage (finalAttrs: {
     ./js-build-fixes.patch
     ./avoid-xulrunner-fetch.patch
     ./build-fixes.patch
-    ./fix-x86_64-darwin.patch
   ];
 
   postPatch = ''
