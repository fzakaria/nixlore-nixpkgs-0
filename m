From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fastfetch: disable enlightment by default
Date: Sun, 14 Jun 2026 17:43:16 +0000
Message-ID: <531730.patch.730d82700790@nixpkgs.nixlore.dev>
In-Reply-To: <531730@nixpkgs.nixlore.dev>
References: <531730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531730/commits/730d82700790b92a1f1401ae6b79c5dbc5b57084
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added to fit into the theme of the full fat fastfetch providing all
features.. but, nixpkgs enlightenment lib isn't packaged well enough and
bloats closure for something that's supposed to just be a lib
dependency.
---
 pkgs/by-name/fa/fastfetch/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/fa/fastfetch/package.nix b/pkgs/by-name/fa/fastfetch/package.nix
index 3fc1154db9e1..c21ce3611bd9 100644
--- a/pkgs/by-name/fa/fastfetch/package.nix
+++ b/pkgs/by-name/fa/fastfetch/package.nix
@@ -54,7 +54,8 @@
   dbusSupport ? true,
   flashfetchSupport ? false,
   terminalSupport ? true,
-  enlightenmentSupport ? true,
+  # NOTE: disabled by default until lib dependency closure is minimal
+  enlightenmentSupport ? false,
   gnomeSupport ? true,
   imageSupport ? true,
   openclSupport ? true,
