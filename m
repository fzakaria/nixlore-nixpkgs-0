From: "Aliaksandr" <grubian2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ocamlPackages.luv: disable auto update
Date: Thu, 12 Feb 2026 01:06:53 +0000
Message-ID: <489600.patch.b1dfa94daeeb@nixpkgs.nixlore.dev>
In-Reply-To: <489600@nixpkgs.nixlore.dev>
References: <489600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489600/commits/b1dfa94daeebd5219f1803846cfe4005176a4e43
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

haxe depends on specific version of luv.
---
 pkgs/development/ocaml-modules/luv/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/ocaml-modules/luv/default.nix b/pkgs/development/ocaml-modules/luv/default.nix
index d055fa210892..207d1a1aea3e 100644
--- a/pkgs/development/ocaml-modules/luv/default.nix
+++ b/pkgs/development/ocaml-modules/luv/default.nix
@@ -1,3 +1,5 @@
+# nixpkgs-update: no auto update
+# haxe depends on specific version of luv
 {
   lib,
   buildDunePackage,
