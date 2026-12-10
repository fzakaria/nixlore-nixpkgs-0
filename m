From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 051/100] nixosTests.zoom-us: add maintainers
Date: Thu, 10 Dec 2026 17:36:49 +0000
Message-ID: <600436.patch.fcc1cabc7c42@nixpkgs.nixlore.dev>
In-Reply-To: <600436@nixpkgs.nixlore.dev>
References: <600436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600436/commits/fcc1cabc7c42e01d64a4ceafd4acfccccbb75edc
X-GitHub-Login: bfortz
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
