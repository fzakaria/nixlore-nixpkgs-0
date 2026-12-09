From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/12] nixos/zoom-us: add maintainers
Date: Wed, 09 Dec 2026 16:47:19 +0000
Message-ID: <599919.patch.c36d15632f92@nixpkgs.nixlore.dev>
In-Reply-To: <599919@nixpkgs.nixlore.dev>
References: <599919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599919/commits/c36d15632f92e767a857210b02afe237f27b7b20
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/zoom-us.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/programs/zoom-us.nix b/nixos/modules/programs/zoom-us.nix
index 22aa2ae3abd1..3ecae9f6ecd3 100644
--- a/nixos/modules/programs/zoom-us.nix
+++ b/nixos/modules/programs/zoom-us.nix
@@ -6,6 +6,8 @@
 }:
 
 {
+  meta = { inherit (pkgs.zoom-us.meta) maintainers; };
+
   options.programs.zoom-us = {
     enable = lib.mkEnableOption "zoom.us video conferencing application";
     package = lib.mkPackageOption pkgs "zoom-us" { };
