From: "Aliaksandr" <41731334+qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] Update pkgs/by-name/ba/bashInteractive/package.nix
Date: Thu, 04 Dec 2025 00:18:16 +0000
Message-ID: <467654.patch.e28cca8ebfcd@nixpkgs.nixlore.dev>
In-Reply-To: <467654@nixpkgs.nixlore.dev>
References: <467654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467654/commits/e28cca8ebfcdfecf73bf3ab1d4b9c7f2751525ab
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Copilot <175728472+Copilot@users.noreply.github.com>
---
 pkgs/by-name/ba/bashInteractive/package.nix | 7 ++-----
 1 file changed, 2 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ba/bashInteractive/package.nix b/pkgs/by-name/ba/bashInteractive/package.nix
index 2e47bcdcd497..ac5bb24458da 100644
--- a/pkgs/by-name/ba/bashInteractive/package.nix
+++ b/pkgs/by-name/ba/bashInteractive/package.nix
@@ -1,6 +1,3 @@
 { bash }:
-let
-  # WARNING: this attribute is used by nix-shell so it shouldn't be removed/renamed
-  bashInteractive = bash;
-in
-bashInteractive
+# WARNING: this attribute is used by nix-shell so it shouldn't be removed/renamed
+bash
