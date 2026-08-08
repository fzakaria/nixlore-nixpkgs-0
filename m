From: "Lin Jian" <me@linj.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] emacs.pkgs.ada-mode: mark as broken
Date: Sat, 08 Aug 2026 14:36:05 +0000
Message-ID: <550502.patch.0d087a33bb45@nixpkgs.nixlore.dev>
In-Reply-To: <550502@nixpkgs.nixlore.dev>
References: <550502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550502/commits/0d087a33bb45891757cdd01a2409c69b88441d6e
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/emacs/elisp-packages/elpa-common-overrides.nix       | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/editors/emacs/elisp-packages/elpa-common-overrides.nix b/pkgs/applications/editors/emacs/elisp-packages/elpa-common-overrides.nix
index e8d8c46ff192..c6b916808613 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/elpa-common-overrides.nix
+++ b/pkgs/applications/editors/emacs/elisp-packages/elpa-common-overrides.nix
@@ -54,6 +54,7 @@ in
 
       meta = previousAttrs.meta // {
         maintainers = [ lib.maintainers.sternenseemann ];
+        broken = true; # https://github.com/NixOS/nixpkgs/issues/544219
       };
     }
   );
