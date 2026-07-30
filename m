From: "Lin Jian" <me@linj.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] DEBUG-CI: add maintainer to magit
Date: Thu, 30 Jul 2026 01:54:40 +0000
Message-ID: <547277.patch.d8d4d0c7bc28@nixpkgs.nixlore.dev>
In-Reply-To: <547277@nixpkgs.nixlore.dev>
References: <547277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547277/commits/d8d4d0c7bc2813f1741878c3c3fa44f32d05dd9c
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../applications/editors/emacs/elisp-packages/melpa-packages.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/editors/emacs/elisp-packages/melpa-packages.nix b/pkgs/applications/editors/emacs/elisp-packages/melpa-packages.nix
index bae97624e9f5..212726d53bd7 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/melpa-packages.nix
+++ b/pkgs/applications/editors/emacs/elisp-packages/melpa-packages.nix
@@ -419,6 +419,7 @@ let
           magit = (buildWithGit super.magit).overrideAttrs (old: {
             meta = old.meta // {
               hydraPlatforms = [ "x86_64-linux" ];
+              maintainers = [ lib.maintainers.linj ];
             };
           });
 
