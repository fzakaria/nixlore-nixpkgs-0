From: "liberodark" <liberodark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] new-session-manager: add riscv64-linux support
Date: Wed, 14 Oct 2026 05:45:21 +0000
Message-ID: <573900.patch.92657c4130e8@nixpkgs.nixlore.dev>
In-Reply-To: <573900@nixpkgs.nixlore.dev>
References: <573900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573900/commits/92657c4130e81ad29cbe31c2e7e8e82c4d7a6cf0
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/new-session-manager/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ne/new-session-manager/package.nix b/pkgs/by-name/ne/new-session-manager/package.nix
index a0afa1c7fc1b..8937070e177d 100644
--- a/pkgs/by-name/ne/new-session-manager/package.nix
+++ b/pkgs/by-name/ne/new-session-manager/package.nix
@@ -40,6 +40,6 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Session manager designed for audio applications";
     maintainers = [ lib.maintainers._6AA4FD ];
     license = lib.licenses.gpl3Plus;
-    platforms = [ "x86_64-linux" ];
+    platforms = lib.platforms.linux;
   };
 })
