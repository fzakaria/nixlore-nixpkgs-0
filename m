From: "David Wronek" <david.wronek@mainlining.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] gnomeExtensions: auto-update
Date: Sun, 22 Feb 2026 18:53:23 +0000
Message-ID: <493095.patch.8c9b6e601423@nixpkgs.nixlore.dev>
In-Reply-To: <493095@nixpkgs.nixlore.dev>
References: <493095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493095/commits/8c9b6e601423414ac9341d10b42ed5d7b566e412
X-GitHub-Login: ungeskriptet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should render #491400 superfluous.

Signed-off-by: David Wronek <david.wronek@mainlining.org>
---
 .../desktops/gnome/extensions/collisions.json |   16 +
 .../gnome/extensions/extensionRenames.nix     |   26 +-
 .../desktops/gnome/extensions/extensions.json | 2459 +++++++++++------
 3 files changed, 1715 insertions(+), 786 deletions(-)

[nixlore: this patch is 2583971 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/desktops/gnome/extensions/collisions.json b/pkgs/desktops/gnome/extensions/collisions.json
diff --git a/pkgs/desktops/gnome/extensions/extensionRenames.nix b/pkgs/desktops/gnome/extensions/extensionRenames.nix
diff --git a/pkgs/desktops/gnome/extensions/extensions.json b/pkgs/desktops/gnome/extensions/extensions.json

The whole patch: https://github.com/NixOS/nixpkgs/commit/8c9b6e601423414ac9341d10b42ed5d7b566e412.patch
