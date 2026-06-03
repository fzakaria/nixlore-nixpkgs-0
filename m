From: "Nils Andre" <nils@neuralink.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libarchive: disable test_option_c.c test
Date: Wed, 03 Jun 2026 03:59:06 +0000
Message-ID: <527396.patch.1f665e5438c5@nixpkgs.nixlore.dev>
In-Reply-To: <527396@nixpkgs.nixlore.dev>
References: <527396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527396/commits/1f665e5438c56261c5d8d9dabc5d0768eca36fe9
X-GitHub-Login: NilsIrl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libarchive/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/li/libarchive/package.nix b/pkgs/by-name/li/libarchive/package.nix
index 8f9f756a2ee9..1c10c5121440 100644
--- a/pkgs/by-name/li/libarchive/package.nix
+++ b/pkgs/by-name/li/libarchive/package.nix
@@ -65,6 +65,7 @@ stdenv.mkDerivation (finalAttrs: {
         #   bsdcpio: linkfile: large inode number truncated: Numerical result out of range
         "cpio/test/test_basic.c"
         "cpio/test/test_format_newc.c"
+        "cpio/test/test_option_c.c"
       ]
       ++ lib.optionals stdenv.hostPlatform.isFreeBSD [
         # Locales are broken while building FreeBSD stdenv
