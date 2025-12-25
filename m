From: "Lin Jian" <me@linj.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] emacsPackages.el-easydraw: remove passthru.updateScript
Date: Thu, 25 Dec 2025 08:47:43 +0000
Message-ID: <474033.patch.6e6842391866@nixpkgs.nixlore.dev>
In-Reply-To: <474033@nixpkgs.nixlore.dev>
References: <474033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474033/commits/6e684239186618ad236ad95ffc70b4df5bdce7dd
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The maintainer is not active.  Remove passthru.updateScript to reduce
bump PRs made by @r-ryantm.
---
 .../elisp-packages/manual-packages/el-easydraw/package.nix      | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/el-easydraw/package.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/el-easydraw/package.nix
index c5a797ec4ad4..597a74d28ab6 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/el-easydraw/package.nix
+++ b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/el-easydraw/package.nix
@@ -21,8 +21,6 @@ melpaBuild {
 
   files = ''(:defaults "msg")'';
 
-  passthru.updateScript = unstableGitUpdater { tagPrefix = "v"; };
-
   meta = {
     homepage = "https://github.com/misohena/el-easydraw";
     description = "Embedded drawing tool for Emacs";
