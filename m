From: "Marcel" <me@m4rc3l.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] forgejo: remove unused coreutils from nativeCheckInputs
Date: Fri, 17 Jul 2026 21:50:34 +0000
Message-ID: <543064.patch.d83946a9eea6@nixpkgs.nixlore.dev>
In-Reply-To: <543064@nixpkgs.nixlore.dev>
References: <543064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543064/commits/d83946a9eea65310a994032c78c77a2ef1aa0a6f
X-GitHub-Login: MarcelCoding
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fo/forgejo/generic.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/by-name/fo/forgejo/generic.nix b/pkgs/by-name/fo/forgejo/generic.nix
index ec5555d62af9..e1b7277aba7f 100644
--- a/pkgs/by-name/fo/forgejo/generic.nix
+++ b/pkgs/by-name/fo/forgejo/generic.nix
@@ -13,7 +13,6 @@
   brotli,
   buildGoModule,
   coreutils,
-  fetchpatch,
   forgejo,
   git,
   gzip,
@@ -80,9 +79,6 @@ buildGoModule rec {
     git
     openssh
     writableTmpDirAsHomeHook
-  ]
-  ++ lib.optionals (lib.versionAtLeast version "16") [
-    coreutils
   ];
 
   patches = [
