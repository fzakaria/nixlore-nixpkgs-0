From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] [chore] python3Packages.plover: fix comment typo
Date: Thu, 07 May 2026 08:55:28 +0000
Message-ID: <517601.patch.3df6649da63e@nixpkgs.nixlore.dev>
In-Reply-To: <517601@nixpkgs.nixlore.dev>
References: <517601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517601/commits/3df6649da63e864847973056b4415ec8ea40a37c
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index f09928ddacb6..1127658af918 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -12701,7 +12701,7 @@ self: super: with self; {
   plotpy = callPackage ../development/python-modules/plotpy { };
 
   # Plover 5 moves from PyQt5 to PySide6,
-  # which is a backward-incompatible change to praphical plugins.
+  # which is a backward-incompatible change to graphical plugins.
   # Use Plover 4 for now (2026-04-26),
   # as the upstream still warns about this in every Plover 5 release,
   # List of unsupported plugins:
