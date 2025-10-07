From: "Linus Karl" <linus@lotz.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] criterion: remove unused libcsptr dependency
Date: Tue, 07 Oct 2025 21:43:34 +0000
Message-ID: <449666.patch.96528ee9d157@nixpkgs.nixlore.dev>
In-Reply-To: <449666@nixpkgs.nixlore.dev>
References: <449666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449666/commits/96528ee9d1578238db6b278f6959c3c7130c052f
X-GitHub-Login: returntoreality
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cr/criterion/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/cr/criterion/package.nix b/pkgs/by-name/cr/criterion/package.nix
index 611aff9167d5..9d508d64d68e 100644
--- a/pkgs/by-name/cr/criterion/package.nix
+++ b/pkgs/by-name/cr/criterion/package.nix
@@ -4,7 +4,6 @@
   fetchFromGitHub,
   boxfort,
   meson,
-  libcsptr,
   pkg-config,
   gettext,
   cmake,
@@ -61,7 +60,6 @@ stdenv.mkDerivation rec {
     (lib.getDev boxfort)
     dyncall
     gettext
-    libcsptr
     nanomsg
     nanopbMalloc
     libgit2
