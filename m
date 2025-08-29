From: "kyehn" <228304369+kyehn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] wipefreespace: remove catap as maintainer
Date: Fri, 29 Aug 2025 04:38:47 +0000
Message-ID: <438122.patch.c776a13c8d6f@nixpkgs.nixlore.dev>
In-Reply-To: <438122@nixpkgs.nixlore.dev>
References: <438122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438122/commits/c776a13c8d6f43c07c60e03bf7a45b7251f5df45
X-GitHub-Login: kyehn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wi/wipefreespace/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/wi/wipefreespace/package.nix b/pkgs/by-name/wi/wipefreespace/package.nix
index b913d55a8000..e8e906a57220 100644
--- a/pkgs/by-name/wi/wipefreespace/package.nix
+++ b/pkgs/by-name/wi/wipefreespace/package.nix
@@ -42,7 +42,7 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://wipefreespace.sourceforge.io";
     license = lib.licenses.gpl2Plus;
     platforms = lib.platforms.linux;
-    maintainers = with lib.maintainers; [ catap ];
+    maintainers = with lib.maintainers; [ ];
     mainProgram = "wipefreespace";
   };
 })
