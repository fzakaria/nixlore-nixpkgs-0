From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] meshcentral: rewrite with buildNpmPackage
Date: Sun, 22 Feb 2026 13:15:33 +0000
Message-ID: <493026.patch.2c553d42eb19@nixpkgs.nixlore.dev>
In-Reply-To: <493026@nixpkgs.nixlore.dev>
References: <493026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493026/commits/2c553d42eb19164d1fbca04b297c139e16675790
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Helps with https://github.com/NixOS/nixpkgs/issues/324246 .
---
 pkgs/by-name/me/meshcentral/package.json |  144 -
 pkgs/by-name/me/meshcentral/package.nix  |   61 +-
 pkgs/by-name/me/meshcentral/run.patch    |   14 +
 pkgs/by-name/me/meshcentral/update.sh    |   54 -
 pkgs/by-name/me/meshcentral/yarn.lock    | 9251 ----------------------
 5 files changed, 38 insertions(+), 9486 deletions(-)
 delete mode 100644 pkgs/by-name/me/meshcentral/package.json
 create mode 100644 pkgs/by-name/me/meshcentral/run.patch
 delete mode 100755 pkgs/by-name/me/meshcentral/update.sh
 delete mode 100644 pkgs/by-name/me/meshcentral/yarn.lock

[nixlore: this patch is 436434 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/by-name/me/meshcentral/package.json b/pkgs/by-name/me/meshcentral/package.json
diff --git a/pkgs/by-name/me/meshcentral/package.nix b/pkgs/by-name/me/meshcentral/package.nix
diff --git a/pkgs/by-name/me/meshcentral/run.patch b/pkgs/by-name/me/meshcentral/run.patch
diff --git a/pkgs/by-name/me/meshcentral/update.sh b/pkgs/by-name/me/meshcentral/update.sh
diff --git a/pkgs/by-name/me/meshcentral/yarn.lock b/pkgs/by-name/me/meshcentral/yarn.lock

The whole patch: https://github.com/NixOS/nixpkgs/commit/2c553d42eb19164d1fbca04b297c139e16675790.patch
