From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fastfetch: disable enlightment by default
Date: Sat, 27 Jun 2026 15:44:38 +0000
Message-ID: <536068.patch.02515d320de4@nixpkgs.nixlore.dev>
In-Reply-To: <536068@nixpkgs.nixlore.dev>
References: <536068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536068/commits/02515d320de4b916a259a4024eb605682936f257
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added to fit into the theme of the full fat fastfetch providing all
features.. but, nixpkgs enlightenment lib isn't packaged well enough and
bloats closure for something that's supposed to just be a lib
dependency.

(cherry picked from commit 730d82700790b92a1f1401ae6b79c5dbc5b57084)
---
 pkgs/by-name/fa/fastfetch/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/fa/fastfetch/package.nix b/pkgs/by-name/fa/fastfetch/package.nix
index 1149ffdad002..bc16318beb17 100644
--- a/pkgs/by-name/fa/fastfetch/package.nix
+++ b/pkgs/by-name/fa/fastfetch/package.nix
@@ -51,7 +51,8 @@
   dbusSupport ? true,
   flashfetchSupport ? false,
   terminalSupport ? true,
-  enlightenmentSupport ? true,
+  # NOTE: disabled by default until lib dependency closure is minimal
+  enlightenmentSupport ? false,
   gnomeSupport ? true,
   imageSupport ? true,
   openclSupport ? true,
