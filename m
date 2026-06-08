From: "Lin Jian" <me@linj.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] emacs: remove dependency gettext
Date: Mon, 08 Jun 2026 02:12:49 +0000
Message-ID: <529355.patch.37c86ba2f772@nixpkgs.nixlore.dev>
In-Reply-To: <529355@nixpkgs.nixlore.dev>
References: <529355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529355/commits/37c86ba2f7726d7bdaae06478f15e6f26feac74e
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is not needed.
---
 pkgs/applications/editors/emacs/make-emacs.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/applications/editors/emacs/make-emacs.nix b/pkgs/applications/editors/emacs/make-emacs.nix
index 22246f9fe962..47da6df04c9e 100644
--- a/pkgs/applications/editors/emacs/make-emacs.nix
+++ b/pkgs/applications/editors/emacs/make-emacs.nix
@@ -249,7 +249,6 @@ stdenv.mkDerivation (finalAttrs: {
   ++ lib.optionals (withPgtk || withX && (withGTK3 || withXwidgets)) [ wrapGAppsHook3 ];
 
   buildInputs = [
-    gettext
     gnutls
     (lib.getDev harfbuzz)
   ]
