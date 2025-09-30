From: "magicquark" <198001825+magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] emacsPackages.cask: 0.9.0 -> 0.9.1
Date: Tue, 30 Sep 2025 19:00:54 +0000
Message-ID: <447561.patch.60e41baf4495@nixpkgs.nixlore.dev>
In-Reply-To: <447561@nixpkgs.nixlore.dev>
References: <447561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447561/commits/60e41baf4495dfa50821cec928ed9d0e8f2f160d
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog:
https://github.com/cask/cask/compare/v0.9.0...v0.9.1
(cherry picked from commit 6d7351801cf49a5a065f5acd867188a9d9210b0f)
---
 .../emacs/elisp-packages/manual-packages/cask/package.nix     | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/cask/package.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/cask/package.nix
index cdf142086385..5cc1b63a38ba 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/cask/package.nix
+++ b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/cask/package.nix
@@ -40,14 +40,14 @@ melpaBuild (
   in
   {
     pname = "cask";
-    version = "0.9.0";
+    version = "0.9.1";
 
     src = fetchFromGitHub {
       name = "cask-source-${finalAttrs.version}";
       owner = "cask";
       repo = "cask";
       rev = "v${finalAttrs.version}";
-      hash = "sha256-91rJFsp2SLk/JY+v6G5JmXH5bg9QnT+qhI8ccNJlI4A=";
+      hash = "sha256-/vinpQ51AuaTbXW4L4MnVonyfzTMvHUF4HViSPBKZxs=";
     };
 
     nativeBuildInputs = [ installShellFiles ];
