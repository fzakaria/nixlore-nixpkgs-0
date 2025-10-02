From: "Anders Kaseorg" <andersk@mit.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 037/100] gnomeExtensions: Update for GNOME 49
Date: Thu, 02 Oct 2025 04:26:34 +0000
Message-ID: <447898.patch.1f8d21d88495@nixpkgs.nixlore.dev>
In-Reply-To: <447898@nixpkgs.nixlore.dev>
References: <447898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447898/commits/1f8d21d884955375378198ed321d6ea0d9688fe9
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Anders Kaseorg <andersk@mit.edu>
---
 .../desktops/gnome/extensions/collisions.json |   17 +-
 pkgs/desktops/gnome/extensions/default.nix    |    3 +-
 .../gnome/extensions/extensionOverrides.nix   |   10 -
 .../desktops/gnome/extensions/extensions.json | 4797 +++++++++++------
 .../gnome/extensions/update-extensions.py     |    3 +-
 5 files changed, 3139 insertions(+), 1691 deletions(-)

[nixlore: this patch is 5558845 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/desktops/gnome/extensions/collisions.json b/pkgs/desktops/gnome/extensions/collisions.json
diff --git a/pkgs/desktops/gnome/extensions/default.nix b/pkgs/desktops/gnome/extensions/default.nix
diff --git a/pkgs/desktops/gnome/extensions/extensionOverrides.nix b/pkgs/desktops/gnome/extensions/extensionOverrides.nix
diff --git a/pkgs/desktops/gnome/extensions/extensions.json b/pkgs/desktops/gnome/extensions/extensions.json
diff --git a/pkgs/desktops/gnome/extensions/update-extensions.py b/pkgs/desktops/gnome/extensions/update-extensions.py

The whole patch: https://github.com/NixOS/nixpkgs/commit/1f8d21d884955375378198ed321d6ea0d9688fe9.patch
