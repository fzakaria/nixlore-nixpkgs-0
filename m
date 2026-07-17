From: "Marcel" <me@m4rc3l.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] forgejo: remove unused coreutils from nativeCheckInputs
Date: Fri, 17 Jul 2026 23:26:43 +0000
Message-ID: <543084.patch.5f21d9285d34@nixpkgs.nixlore.dev>
In-Reply-To: <543084@nixpkgs.nixlore.dev>
References: <543084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543084/commits/5f21d9285d348fddcb530d8ec07a4f99642d9eaa
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit d83946a9eea65310a994032c78c77a2ef1aa0a6f)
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
