From: "David Wronek" <david.wronek@mainlining.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnomeExtensions: auto-update
Date: Mon, 31 Aug 2026 04:12:59 +0000
Message-ID: <558237.patch.e2793c07ebec@nixpkgs.nixlore.dev>
In-Reply-To: <558237@nixpkgs.nixlore.dev>
References: <558237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558237/commits/e2793c07ebec6a828df2da34ebf921fbe1946eda
X-GitHub-Login: ungeskriptet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: David Wronek <david.wronek@mainlining.org>
---
 .../desktops/gnome/extensions/collisions.json |    8 +
 .../gnome/extensions/extensionOverrides.nix   |    7 -
 .../gtk4-ding_at_smedius.gitlab.com.patch     |   62 +-
 .../gnome/extensions/extensionRenames.nix     |    6 +
 .../desktops/gnome/extensions/extensions.json | 2324 +++++++++++------
 5 files changed, 1549 insertions(+), 858 deletions(-)

[nixlore: this patch is 2599981 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/desktops/gnome/extensions/collisions.json b/pkgs/desktops/gnome/extensions/collisions.json
diff --git a/pkgs/desktops/gnome/extensions/extensionOverrides.nix b/pkgs/desktops/gnome/extensions/extensionOverrides.nix
diff --git a/pkgs/desktops/gnome/extensions/extensionOverridesPatches/gtk4-ding_at_smedius.gitlab.com.patch b/pkgs/desktops/gnome/extensions/extensionOverridesPatches/gtk4-ding_at_smedius.gitlab.com.patch
diff --git a/pkgs/desktops/gnome/extensions/extensionRenames.nix b/pkgs/desktops/gnome/extensions/extensionRenames.nix
diff --git a/pkgs/desktops/gnome/extensions/extensions.json b/pkgs/desktops/gnome/extensions/extensions.json

The whole patch: https://github.com/NixOS/nixpkgs/commit/e2793c07ebec6a828df2da34ebf921fbe1946eda.patch
