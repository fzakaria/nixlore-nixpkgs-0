From: "mannerbund" <apostalimus@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] eglot-booster: remove myself from maintainers
Date: Fri, 16 Oct 2026 12:21:35 +0000
Message-ID: <574821.patch.5908e24d0184@nixpkgs.nixlore.dev>
In-Reply-To: <574821@nixpkgs.nixlore.dev>
References: <574821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574821/commits/5908e24d01840e05f3a255c644c922904c249f7c
X-GitHub-Login: gutworm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Author has archived the repository and it is no longer developed.
---
 .../elisp-packages/manual-packages/eglot-booster/package.nix    | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/eglot-booster/package.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/eglot-booster/package.nix
index e11936f7e5a3..606d24281786 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/eglot-booster/package.nix
+++ b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/eglot-booster/package.nix
@@ -22,6 +22,6 @@ melpaBuild {
     homepage = "https://github.com/jdtsmith/eglot-booster";
     description = "Boost eglot using lsp-booster";
     license = lib.licenses.gpl3Only;
-    maintainers = with lib.maintainers; [ mannerbund ];
+    maintainers = [ ];
   };
 }
