From: =?utf-8?q?=C3=89tienne_Lafarge?= <etienne.lafarge@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] vimPlugins(augment.vim): change main branch to prerelease
Date: Fri, 08 Aug 2025 13:08:23 +0000
Message-ID: <432005.patch.c214b7fc2c06@nixpkgs.nixlore.dev>
In-Reply-To: <432005@nixpkgs.nixlore.dev>
References: <432005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432005/commits/c214b7fc2c061186bf051c479735f188e8daed53
X-GitHub-Login: elafarge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The augment team has seemingly switched their development branch from
master to prerelease.

They haven't been merging anything on master and yet, they've been
releasing new tags from the prerelease branch on a regular basis.

This commit changes the tracked branch for this vim plugin from `master`
to `prerelease` so that we get all of Augment's recent good stuff :)
---
 pkgs/applications/editors/vim/plugins/vim-plugin-names | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/vim/plugins/vim-plugin-names b/pkgs/applications/editors/vim/plugins/vim-plugin-names
index bd3bb2a47c2e..e3d3bc31cb84 100644
--- a/pkgs/applications/editors/vim/plugins/vim-plugin-names
+++ b/pkgs/applications/editors/vim/plugins/vim-plugin-names
@@ -83,7 +83,7 @@ https://github.com/prabirshrestha/asyncomplete.vim/,,
 https://github.com/skywind3000/asyncrun.vim/,,
 https://github.com/skywind3000/asynctasks.vim/,,
 https://github.com/vmchale/ats-vim/,,
-https://github.com/augmentcode/augment.vim/,HEAD,
+https://github.com/augmentcode/augment.vim/,prerelease,
 https://github.com/ray-x/aurora/,,
 https://github.com/Jay-Madden/auto-fix-return.nvim/,HEAD,
 https://github.com/hotwatermorning/auto-git-diff/,,
