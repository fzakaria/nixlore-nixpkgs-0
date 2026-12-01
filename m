From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] tr-patcher: enable on darwin
Date: Tue, 01 Dec 2026 23:42:13 +0000
Message-ID: <596342.patch.74df2e836c89@nixpkgs.nixlore.dev>
In-Reply-To: <596342@nixpkgs.nixlore.dev>
References: <596342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596342/commits/74df2e836c8955a89bb7559851e90357b51aba1c
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/tr/tr-patcher/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/tr/tr-patcher/package.nix b/pkgs/by-name/tr/tr-patcher/package.nix
index 4a93f33eef5d..582ec00f3be8 100644
--- a/pkgs/by-name/tr/tr-patcher/package.nix
+++ b/pkgs/by-name/tr/tr-patcher/package.nix
@@ -40,6 +40,6 @@ stdenv.mkDerivation {
     sourceProvenance = with lib.sourceTypes; [ binaryBytecode ];
     license = lib.licenses.gpl3;
     maintainers = [ lib.maintainers.marius851000 ];
-    platforms = lib.platforms.linux;
+    platforms = lib.platforms.unix;
   };
 }
