From: "06kellyjac" <dev@j-k.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] bashdb: specify gpl2 license type as plus
Date: Wed, 03 Sep 2025 12:50:39 +0000
Message-ID: <439846.patch.adf3bf88f338@nixpkgs.nixlore.dev>
In-Reply-To: <439846@nixpkgs.nixlore.dev>
References: <439846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439846/commits/adf3bf88f3380020b5b2fe9233ec4b37a33fc323
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ba/bashdb/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ba/bashdb/package.nix b/pkgs/by-name/ba/bashdb/package.nix
index ef2b7d9d133b..7fd329f914d9 100644
--- a/pkgs/by-name/ba/bashdb/package.nix
+++ b/pkgs/by-name/ba/bashdb/package.nix
@@ -47,7 +47,7 @@ stdenv.mkDerivation {
     description = "Bash script debugger";
     mainProgram = "bashdb";
     homepage = "https://bashdb.sourceforge.net/";
-    license = lib.licenses.gpl2;
+    license = lib.licenses.gpl2Plus;
     platforms = lib.platforms.linux;
   };
 }
