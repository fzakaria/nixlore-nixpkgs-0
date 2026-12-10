From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 050/100] nixos/zoom-us: add maintainers
Date: Thu, 10 Dec 2026 17:36:48 +0000
Message-ID: <600436.patch.ea76c2545827@nixpkgs.nixlore.dev>
In-Reply-To: <600436@nixpkgs.nixlore.dev>
References: <600436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600436/commits/ea76c25458273109066c5b6ee86ecc071cd94546
X-GitHub-Login: bfortz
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
