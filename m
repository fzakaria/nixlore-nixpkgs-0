From: "Kevin Amado" <kamadorueda@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] go-mtpfs: add kamadorueda to maintainers
Date: Mon, 09 Nov 2026 06:04:12 +0000
Message-ID: <585277.patch.7f1bfd34d028@nixpkgs.nixlore.dev>
In-Reply-To: <585277@nixpkgs.nixlore.dev>
References: <585277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585277/commits/7f1bfd34d028fef09fe1f85188330c59e0e255f9
X-GitHub-Login: kamadorueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code
---
 pkgs/by-name/go/go-mtpfs/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/go/go-mtpfs/package.nix b/pkgs/by-name/go/go-mtpfs/package.nix
index a1f7dd1a5046..8206df8f0b10 100644
--- a/pkgs/by-name/go/go-mtpfs/package.nix
+++ b/pkgs/by-name/go/go-mtpfs/package.nix
@@ -38,7 +38,7 @@ buildGoModule (finalAttrs: {
     description = "Simple FUSE filesystem for mounting Android devices as a MTP device";
     homepage = "https://github.com/hanwen/go-mtpfs";
     license = lib.licenses.bsd3;
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ kamadorueda ];
     broken = stdenv.hostPlatform.isDarwin;
     mainProgram = "go-mtpfs";
   };
