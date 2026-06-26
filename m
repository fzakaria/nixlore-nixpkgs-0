From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Revert "gcc: fix download issue for new release"
Date: Fri, 26 Jun 2026 09:14:50 +0000
Message-ID: <535556.patch.035141be98cd@nixpkgs.nixlore.dev>
In-Reply-To: <535556@nixpkgs.nixlore.dev>
References: <535556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535556/commits/035141be98cd7f4d904535ce60ffcbeb360ccf32
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit a237f34fe760618b117993a49018e4199ae66880.
---
 pkgs/build-support/fetchurl/mirrors.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/build-support/fetchurl/mirrors.nix b/pkgs/build-support/fetchurl/mirrors.nix
index cf30c54fe8c3..5d7ebc7cd87b 100644
--- a/pkgs/build-support/fetchurl/mirrors.nix
+++ b/pkgs/build-support/fetchurl/mirrors.nix
@@ -54,8 +54,6 @@
 
   # GCC
   gcc = [
-    "https://gcc.gnu.org/pub/gcc/"
-    "https://sourceware.org/pub/gcc/"
     "https://mirror.koddos.net/gcc/"
     "https://bigsearcher.com/mirrors/gcc/"
     "ftp://ftp.nluug.nl/mirror/languages/gcc/"
