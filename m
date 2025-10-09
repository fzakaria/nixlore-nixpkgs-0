From: "pancho horrillo" <pancho@pancho.name>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_emacs:_adjust_URL_to_comment_in_Emacs=E2=80=99_NEWS?= =?utf-8?q?_file?=
Date: Thu, 09 Oct 2025 08:45:54 +0000
Message-ID: <450216.patch.0271b366b795@nixpkgs.nixlore.dev>
In-Reply-To: <450216@nixpkgs.nixlore.dev>
References: <450216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450216/commits/0271b366b795c9acbdf72a1859631bc716e42659
X-GitHub-Login: panchoh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

By using a tag instead of a branch we protect ourselves against
code/docs reorganization upstream.

Co-authored-by: Anderson Torres <anderson.torres.8519@gmail.com>
---
 pkgs/applications/editors/emacs/make-emacs.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/emacs/make-emacs.nix b/pkgs/applications/editors/emacs/make-emacs.nix
index 8a4ed7645b1c..bace8a010ee1 100644
--- a/pkgs/applications/editors/emacs/make-emacs.nix
+++ b/pkgs/applications/editors/emacs/make-emacs.nix
@@ -79,7 +79,7 @@
   withGTK3 ? withPgtk && !noGui,
   withGlibNetworking ? withPgtk || withGTK3 || (withX && withXwidgets),
   withGpm ? stdenv.hostPlatform.isLinux,
-  # https://github.com/emacs-mirror/emacs/blob/master/etc/NEWS.27#L140-L142
+  # https://github.com/emacs-mirror/emacs/blob/emacs-27.2/etc/NEWS#L118-L120
   withImageMagick ? false,
   # Emacs 30+ has native JSON support
   withJansson ? lib.versionOlder version "30",
