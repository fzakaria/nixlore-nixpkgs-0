From: "Raito Bezarius" <masterancpp@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] qemu: enable canokey support by default
Date: Mon, 27 Apr 2026 14:22:56 +0000
Message-ID: <514045.patch.a2b2893fce70@nixpkgs.nixlore.dev>
In-Reply-To: <514045@nixpkgs.nixlore.dev>
References: <514045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514045/commits/a2b2893fce70eca25259ba957f58747503db7348
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Canokey QEMU is now repaired and has been updated last month.
Turning it on because Canokey is really convenient.

Change-Id: Iffef48cdf3defc8a54d3a83e4da33daedf30cc61
Signed-off-by: Raito Bezarius <masterancpp@gmail.com>
---
 pkgs/by-name/qe/qemu/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/qe/qemu/package.nix b/pkgs/by-name/qe/qemu/package.nix
index 31515f58d636..458471b83f4c 100644
--- a/pkgs/by-name/qe/qemu/package.nix
+++ b/pkgs/by-name/qe/qemu/package.nix
@@ -90,7 +90,7 @@
   liburing,
   fuseSupport ? stdenv.hostPlatform.isLinux && !minimal,
   fuse3,
-  canokeySupport ? false,
+  canokeySupport ? !minimal,
   canokey-qemu,
   u2fEmuSupport ? false,
   libu2f-emu,
