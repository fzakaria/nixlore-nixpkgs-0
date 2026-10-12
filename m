From: "liberodark" <liberodark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] minimp3: add riscv64-linux support
Date: Mon, 12 Oct 2026 12:04:13 +0000
Message-ID: <573169.patch.f8a3747c620e@nixpkgs.nixlore.dev>
In-Reply-To: <573169@nixpkgs.nixlore.dev>
References: <573169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573169/commits/f8a3747c620ee1b16297bad247244fbc4e3e8d4f
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mi/minimp3/package.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/mi/minimp3/package.nix b/pkgs/by-name/mi/minimp3/package.nix
index 6e037c0400ff..99aa8de048a6 100644
--- a/pkgs/by-name/mi/minimp3/package.nix
+++ b/pkgs/by-name/mi/minimp3/package.nix
@@ -35,7 +35,11 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     license = lib.licenses.cc0;
     maintainers = [ lib.maintainers.ryand56 ];
     platforms = lib.intersectLists lib.platforms.linux (
-      lib.platforms.x86 ++ lib.platforms.x86_64 ++ lib.platforms.aarch64
+      lib.platforms.x86
+      ++ lib.platforms.x86_64
+      ++ lib.platforms.aarch64
+      ++ lib.platforms.riscv64
+      ++ lib.platforms.loongarch64
     );
   };
 })
