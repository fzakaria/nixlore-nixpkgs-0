From: "Aliaksandr" <grubian2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ocamlPackages.extlib-1-7-7: disable auto update
Date: Thu, 12 Feb 2026 01:06:52 +0000
Message-ID: <489600.patch.4c4b149f9531@nixpkgs.nixlore.dev>
In-Reply-To: <489600@nixpkgs.nixlore.dev>
References: <489600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489600/commits/4c4b149f95311cb84d1dfda0b9337074a7ea1e9f
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a versioned attribute that should not be updated.
---
 pkgs/development/ocaml-modules/extlib/1.7.7.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/ocaml-modules/extlib/1.7.7.nix b/pkgs/development/ocaml-modules/extlib/1.7.7.nix
index 0e4f326e177c..643e05972142 100644
--- a/pkgs/development/ocaml-modules/extlib/1.7.7.nix
+++ b/pkgs/development/ocaml-modules/extlib/1.7.7.nix
@@ -1,3 +1,4 @@
+# nixpkgs-update: no auto update
 # Older version of extlib for Haxe 4.0 and 4.1.
 # May be replaceable by the next extlib + extlib-base64 release.
 {
