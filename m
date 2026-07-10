From: "Lin Jian" <me@linj.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] emacs.pkgs.color-theme-solarized: remove ignoreCompilationError
Date: Fri, 10 Jul 2026 05:44:27 +0000
Message-ID: <540214.patch.d40c97363d75@nixpkgs.nixlore.dev>
In-Reply-To: <540214@nixpkgs.nixlore.dev>
References: <540214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540214/commits/d40c97363d75bf22fc375a9e2405bfa0dee0e4c4
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It builds fine for Emacs 30 and 31.

Closes: #335408
---
 .../manual-packages/color-theme-solarized/package.nix          | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/color-theme-solarized/package.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/color-theme-solarized/package.nix
index 2bbfb02d7f96..6b67b2605c15 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/color-theme-solarized/package.nix
+++ b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/color-theme-solarized/package.nix
@@ -18,9 +18,6 @@ melpaBuild {
 
   files = ''(:defaults (:exclude "color-theme-solarized-pkg.el"))'';
 
-  # https://github.com/NixOS/nixpkgs/issues/335408
-  ignoreCompilationError = true;
-
   meta = {
     homepage = "http://ethanschoonover.com/solarized";
     description = "Precision colors for machines and people; Emacs implementation";
