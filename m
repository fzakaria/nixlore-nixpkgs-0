From: "Lin Jian" <me@linj.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] emacs.pkgs.session-management-for-emacs: 2.2a -> 2.4b
Date: Fri, 10 Jul 2026 05:44:28 +0000
Message-ID: <540214.patch.a12b4bcd86ab@nixpkgs.nixlore.dev>
In-Reply-To: <540214@nixpkgs.nixlore.dev>
References: <540214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540214/commits/a12b4bcd86ab62a9e857aa07cf2b9f1626691813
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../session-management-for-emacs/package.nix             | 9 +++------
 1 file changed, 3 insertions(+), 6 deletions(-)

diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/session-management-for-emacs/package.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/session-management-for-emacs/package.nix
index f66bf92548bd..d0198a8adbaf 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/session-management-for-emacs/package.nix
+++ b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/session-management-for-emacs/package.nix
@@ -7,17 +7,14 @@
 melpaBuild (finalAttrs: {
   pname = "session-management-for-emacs";
   ename = "session";
-  version = "2.2a";
-  melpaVersion = "2.2"; # default value derived from version is not valid for Emacs
+  version = "2.4b";
+  melpaVersion = "2.4"; # default value derived from version is not valid for Emacs
 
   src = fetchzip {
     url = "mirror://sourceforge/emacs-session/session-${finalAttrs.version}.tar.gz";
-    hash = "sha256-lc6NIX+lx97qCs5JqG7x0iVE6ki09Gy7DEQuPW2c+7s=";
+    hash = "sha256-xF/hyUyerZPXgklOn2DElJtbyPZqSG/6S2PPxh971F0=";
   };
 
-  # https://github.com/NixOS/nixpkgs/issues/335421
-  ignoreCompilationError = true;
-
   meta = {
     /*
       installation: add to your ~/.emacs
