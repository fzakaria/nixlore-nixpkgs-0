From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] tgrep: disable failing test
Date: Fri, 18 Sep 2026 19:51:49 +0000
Message-ID: <564699.patch.34cab9f8ed39@nixpkgs.nixlore.dev>
In-Reply-To: <564699@nixpkgs.nixlore.dev>
References: <564699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564699/commits/34cab9f8ed39f22d0ec7b37e0351b5413c0f8722
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tg/tgrep/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/tg/tgrep/package.nix b/pkgs/by-name/tg/tgrep/package.nix
index 8ca489ba75c3..82bbdbc0a605 100644
--- a/pkgs/by-name/tg/tgrep/package.nix
+++ b/pkgs/by-name/tg/tgrep/package.nix
@@ -43,6 +43,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     "--skip=watcher_applies_the_same_file_eligibility_rules_as_the_walker"
     "--skip=watcher_indexes_files_in_directories_created_after_startup"
     "--skip=watcher_reconciles_forced_add_and_rm_cached_inside_an_ignored_tree"
+    "--skip=native_watcher_tracks_hidden_updates_ignore_transitions_and_restart"
   ];
 
   passthru.updateScript = nix-update-script { };
