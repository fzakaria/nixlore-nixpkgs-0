From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/12] nixosTests.zoom-us: add maintainers
Date: Wed, 09 Dec 2026 16:47:20 +0000
Message-ID: <599919.patch.57df4d1a1b74@nixpkgs.nixlore.dev>
In-Reply-To: <599919@nixpkgs.nixlore.dev>
References: <599919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599919/commits/57df4d1a1b740899577541408e9e5d13226fb153
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/zoom-us.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/nixos/tests/zoom-us.nix b/nixos/tests/zoom-us.nix
index aa5a082d403d..76a64d7f311d 100644
--- a/nixos/tests/zoom-us.nix
+++ b/nixos/tests/zoom-us.nix
@@ -1,6 +1,12 @@
-{ hostPkgs, lib, ... }:
+{
+  hostPkgs,
+  lib,
+  pkgs,
+  ...
+}:
 {
   name = "zoom-us";
+  meta = { inherit (pkgs.zoom-us.meta) maintainers; };
 
   nodes.machine =
     { pkgs, ... }:
