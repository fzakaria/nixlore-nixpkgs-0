From: "Oliver Hagenauer" <oliverhagenauer@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] notion-electron: update electron to 44
Date: Wed, 21 Oct 2026 06:06:57 +0000
Message-ID: <576701.patch.a0825517237a@nixpkgs.nixlore.dev>
In-Reply-To: <576701@nixpkgs.nixlore.dev>
References: <576701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576701/commits/a0825517237a8971da46d735232e14393481e7c3
X-GitHub-Login: Mowerick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/no/notion-electron/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/no/notion-electron/package.nix b/pkgs/by-name/no/notion-electron/package.nix
index 463353b0ed53..4131da8a96e2 100644
--- a/pkgs/by-name/no/notion-electron/package.nix
+++ b/pkgs/by-name/no/notion-electron/package.nix
@@ -4,7 +4,7 @@
   buildNpmPackage,
   makeWrapper,
   desktop-file-utils,
-  electron_42,
+  electron_44,
   nix-update-script,
 }:
 
@@ -48,7 +48,7 @@ buildNpmPackage (finalAttrs: {
       $out/share/applications/notion-electron.desktop
 
     # Disable update functionality as it will be handled via nixpkgs
-    makeWrapper ${electron_42}/bin/electron $out/bin/notion-electron \
+    makeWrapper ${electron_44}/bin/electron $out/bin/notion-electron \
               --add-flags '--disable-update-functionality' \
               --add-flags $out/lib/node_modules/notion-electron
   '';
