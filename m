From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] emacs: remove unused parameters
Date: Mon, 08 Sep 2025 19:35:49 +0000
Message-ID: <441282.patch.4ccfc2bfaf06@nixpkgs.nixlore.dev>
In-Reply-To: <441282@nixpkgs.nixlore.dev>
References: <441282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441282/commits/4ccfc2bfaf0602f8ce383b7fa7b6427042223ba8
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/emacs/make-emacs.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/applications/editors/emacs/make-emacs.nix b/pkgs/applications/editors/emacs/make-emacs.nix
index e3a882b1afb1..609af6c3ea39 100644
--- a/pkgs/applications/editors/emacs/make-emacs.nix
+++ b/pkgs/applications/editors/emacs/make-emacs.nix
@@ -62,7 +62,6 @@
   texinfo,
   webkitgtk_4_0,
   wrapGAppsHook3,
-  writeText,
   zlib,
 
   # Boolean flags
