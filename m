From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/17] mastodon: move to pkgs/by-name
Date: Wed, 18 Feb 2026 23:03:39 +0000
Message-ID: <491903.patch.02ac8e228cdf@nixpkgs.nixlore.dev>
In-Reply-To: <491903@nixpkgs.nixlore.dev>
References: <491903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491903/commits/02ac8e228cdf041060bb7c1b8d1140da54fe706d
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this shouldn't create any rebuilds
---
 pkgs/by-name/ma/mastodon/gemset.nix          | 4891 ++++++++++++++++++
 pkgs/by-name/ma/mastodon/missing-hashes.json |   79 +
 pkgs/by-name/ma/mastodon/package.nix         |  198 +
 pkgs/by-name/ma/mastodon/source.nix          |   23 +
 pkgs/by-name/ma/mastodon/update.sh           |  118 +
 pkgs/servers/mastodon/default.nix            |  192 -
 pkgs/servers/mastodon/gemset.nix             | 4891 ------------------
 pkgs/servers/mastodon/missing-hashes.json    |   79 -
 pkgs/servers/mastodon/source.nix             |   23 -
 pkgs/servers/mastodon/update.sh              |  118 -
 pkgs/top-level/all-packages.nix              |    7 -
 11 files changed, 5309 insertions(+), 5310 deletions(-)
 create mode 100644 pkgs/by-name/ma/mastodon/gemset.nix
 create mode 100644 pkgs/by-name/ma/mastodon/missing-hashes.json
 create mode 100644 pkgs/by-name/ma/mastodon/package.nix
 create mode 100644 pkgs/by-name/ma/mastodon/source.nix
 create mode 100755 pkgs/by-name/ma/mastodon/update.sh
 delete mode 100644 pkgs/servers/mastodon/default.nix
 delete mode 100644 pkgs/servers/mastodon/gemset.nix
 delete mode 100644 pkgs/servers/mastodon/missing-hashes.json
 delete mode 100644 pkgs/servers/mastodon/source.nix
 delete mode 100755 pkgs/servers/mastodon/update.sh

[nixlore: this patch is 285389 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/by-name/ma/mastodon/gemset.nix b/pkgs/by-name/ma/mastodon/gemset.nix
diff --git a/pkgs/by-name/ma/mastodon/missing-hashes.json b/pkgs/by-name/ma/mastodon/missing-hashes.json
diff --git a/pkgs/by-name/ma/mastodon/package.nix b/pkgs/by-name/ma/mastodon/package.nix
diff --git a/pkgs/by-name/ma/mastodon/source.nix b/pkgs/by-name/ma/mastodon/source.nix
diff --git a/pkgs/by-name/ma/mastodon/update.sh b/pkgs/by-name/ma/mastodon/update.sh
diff --git a/pkgs/servers/mastodon/default.nix b/pkgs/servers/mastodon/default.nix
diff --git a/pkgs/servers/mastodon/gemset.nix b/pkgs/servers/mastodon/gemset.nix
diff --git a/pkgs/servers/mastodon/missing-hashes.json b/pkgs/servers/mastodon/missing-hashes.json
diff --git a/pkgs/servers/mastodon/source.nix b/pkgs/servers/mastodon/source.nix
diff --git a/pkgs/servers/mastodon/update.sh b/pkgs/servers/mastodon/update.sh
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/02ac8e228cdf041060bb7c1b8d1140da54fe706d.patch
