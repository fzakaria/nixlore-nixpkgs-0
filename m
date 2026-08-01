From: "Lin Jian" <me@linj.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] emacs.pkgs.consult-gh-forge: remove unneeded override
Date: Sat, 01 Aug 2026 13:55:00 +0000
Message-ID: <548095.patch.cb2c93ea3219@nixpkgs.nixlore.dev>
In-Reply-To: <548095@nixpkgs.nixlore.dev>
References: <548095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548095/commits/cb2c93ea3219116ac1a76e156efb6c63b5fabe16
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/emacs/elisp-packages/melpa-packages.nix            | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/applications/editors/emacs/elisp-packages/melpa-packages.nix b/pkgs/applications/editors/emacs/elisp-packages/melpa-packages.nix
index 6a558d7d52ad..5616210cf507 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/melpa-packages.nix
+++ b/pkgs/applications/editors/emacs/elisp-packages/melpa-packages.nix
@@ -951,9 +951,6 @@ let
           # needs network during compilation
           consult-gh-embark = ignoreCompilationError super.consult-gh-embark;
 
-          # needs network during compilation
-          consult-gh-forge = ignoreCompilationError super.consult-gh-forge;
-
           # needs network during compilation
           consult-gh-with-pr-review = ignoreCompilationError super.consult-gh-with-pr-review;
 
