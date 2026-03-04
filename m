From: "Leona Maroni" <dev@leona.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gitlab: 18.8.5 -> 18.9.1
Date: Wed, 04 Mar 2026 09:36:35 +0000
Message-ID: <496525.patch.4c81fa1f7c88@nixpkgs.nixlore.dev>
In-Reply-To: <496525@nixpkgs.nixlore.dev>
References: <496525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496525/commits/4c81fa1f7c884e43ecbbe7a9abee90cab4b41bca
X-GitHub-Login: yayayayaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://about.gitlab.com/releases/2026/02/19/gitlab-18-9-released/
(cherry picked from commit ad0eb45e151740031a58fd67a9b851fbd756079e)
---
 .../gi/gitaly/dont-clone-git-repo.patch       |   14 +-
 pkgs/by-name/gi/gitaly/git-data.json          |    6 +-
 pkgs/by-name/gi/gitaly/git.nix                |    8 +
 pkgs/by-name/gi/gitaly/package.nix            |    6 +-
 .../code-parser.nix                           |    6 +-
 .../gitlab-elasticsearch-indexer/package.nix  |    6 +-
 pkgs/by-name/gi/gitlab-pages/package.nix      |    4 +-
 pkgs/by-name/gi/gitlab-shell/package.nix      |    6 +-
 .../remove-hardcoded-locations.patch          |   20 +-
 pkgs/by-name/gi/gitlab/data.json              |   22 +-
 .../gi/gitlab/ee-frontend-islands-yarn.lock   | 5427 -----------------
 .../gi/gitlab/gitlab-workhorse/default.nix    |    4 +-
 pkgs/by-name/gi/gitlab/package.nix            |   61 +-
 pkgs/by-name/gi/gitlab/rubyEnv/Gemfile        |   50 +-
 pkgs/by-name/gi/gitlab/rubyEnv/Gemfile.lock   |  159 +-
 pkgs/by-name/gi/gitlab/rubyEnv/gemset.nix     |  197 +-
 .../ruby-modules/gem-config/default.nix       |   51 -
 17 files changed, 301 insertions(+), 5746 deletions(-)
 delete mode 100644 pkgs/by-name/gi/gitlab/ee-frontend-islands-yarn.lock

[nixlore: this patch is 329777 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/by-name/gi/gitaly/dont-clone-git-repo.patch b/pkgs/by-name/gi/gitaly/dont-clone-git-repo.patch
diff --git a/pkgs/by-name/gi/gitaly/git-data.json b/pkgs/by-name/gi/gitaly/git-data.json
diff --git a/pkgs/by-name/gi/gitaly/git.nix b/pkgs/by-name/gi/gitaly/git.nix
diff --git a/pkgs/by-name/gi/gitaly/package.nix b/pkgs/by-name/gi/gitaly/package.nix
diff --git a/pkgs/by-name/gi/gitlab-elasticsearch-indexer/code-parser.nix b/pkgs/by-name/gi/gitlab-elasticsearch-indexer/code-parser.nix
diff --git a/pkgs/by-name/gi/gitlab-elasticsearch-indexer/package.nix b/pkgs/by-name/gi/gitlab-elasticsearch-indexer/package.nix
diff --git a/pkgs/by-name/gi/gitlab-pages/package.nix b/pkgs/by-name/gi/gitlab-pages/package.nix
diff --git a/pkgs/by-name/gi/gitlab-shell/package.nix b/pkgs/by-name/gi/gitlab-shell/package.nix
diff --git a/pkgs/by-name/gi/gitlab-shell/remove-hardcoded-locations.patch b/pkgs/by-name/gi/gitlab-shell/remove-hardcoded-locations.patch
diff --git a/pkgs/by-name/gi/gitlab/data.json b/pkgs/by-name/gi/gitlab/data.json
diff --git a/pkgs/by-name/gi/gitlab/ee-frontend-islands-yarn.lock b/pkgs/by-name/gi/gitlab/ee-frontend-islands-yarn.lock
diff --git a/pkgs/by-name/gi/gitlab/gitlab-workhorse/default.nix b/pkgs/by-name/gi/gitlab/gitlab-workhorse/default.nix
diff --git a/pkgs/by-name/gi/gitlab/package.nix b/pkgs/by-name/gi/gitlab/package.nix
diff --git a/pkgs/by-name/gi/gitlab/rubyEnv/Gemfile b/pkgs/by-name/gi/gitlab/rubyEnv/Gemfile
diff --git a/pkgs/by-name/gi/gitlab/rubyEnv/Gemfile.lock b/pkgs/by-name/gi/gitlab/rubyEnv/Gemfile.lock
diff --git a/pkgs/by-name/gi/gitlab/rubyEnv/gemset.nix b/pkgs/by-name/gi/gitlab/rubyEnv/gemset.nix
diff --git a/pkgs/development/ruby-modules/gem-config/default.nix b/pkgs/development/ruby-modules/gem-config/default.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/4c81fa1f7c884e43ecbbe7a9abee90cab4b41bca.patch
