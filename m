From: "Lin Jian" <me@linj.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] emacs.pkgs.xr: remove ignoreCompilationError which is not needed now
Date: Fri, 10 Jul 2026 05:44:26 +0000
Message-ID: <540214.patch.19f097d60a64@nixpkgs.nixlore.dev>
In-Reply-To: <540214@nixpkgs.nixlore.dev>
References: <540214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540214/commits/19f097d60a64880edc00b57a0fa670350a4ac3ff
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It builds fine for Emacs 30 and 31.

Closes: #342489
---
 .../editors/emacs/elisp-packages/elpa-common-overrides.nix     | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/applications/editors/emacs/elisp-packages/elpa-common-overrides.nix b/pkgs/applications/editors/emacs/elisp-packages/elpa-common-overrides.nix
index 818646630cc5..e8d8c46ff192 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/elpa-common-overrides.nix
+++ b/pkgs/applications/editors/emacs/elisp-packages/elpa-common-overrides.nix
@@ -323,8 +323,5 @@ in
       '';
   });
 
-  # native-ice https://github.com/mattiase/xr/issues/9
-  xr = ignoreCompilationError super.xr;
-
   # keep-sorted end
 }
