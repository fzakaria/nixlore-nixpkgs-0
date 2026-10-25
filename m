From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/13] nixos/profiles/base: remove fuse2
Date: Sun, 25 Oct 2026 14:53:31 +0000
Message-ID: <578828.patch.c561f215a30a@nixpkgs.nixlore.dev>
In-Reply-To: <578828@nixpkgs.nixlore.dev>
References: <578828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578828/commits/c561f215a30ad7a22b84cd507eb685f0c2275470
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/profiles/base.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/nixos/modules/profiles/base.nix b/nixos/modules/profiles/base.nix
index b7dd6477984e..b3613558b29e 100644
--- a/nixos/modules/profiles/base.nix
+++ b/nixos/modules/profiles/base.nix
@@ -27,7 +27,6 @@
     pkgs.vim
 
     # Some networking tools.
-    pkgs.fuse
     pkgs.fuse3
     pkgs.sshfs-fuse
     pkgs.socat
