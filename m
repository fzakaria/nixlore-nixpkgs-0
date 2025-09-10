From: "Jon Seager" <jon@sgrs.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] multipass: remove `jnsgruk` as a maintainer
Date: Wed, 10 Sep 2025 13:47:45 +0000
Message-ID: <441778.patch.d7a3bd3cef4b@nixpkgs.nixlore.dev>
In-Reply-To: <441778@nixpkgs.nixlore.dev>
References: <441778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441778/commits/d7a3bd3cef4b83d62d88a2a50af832f590f2705b
X-GitHub-Login: jnsgruk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/multipass.nix             | 2 +-
 pkgs/by-name/mu/multipass/package.nix | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/tests/multipass.nix b/nixos/tests/multipass.nix
index 33919cde81ed..f5151f4acbde 100644
--- a/nixos/tests/multipass.nix
+++ b/nixos/tests/multipass.nix
@@ -12,7 +12,7 @@ in
 {
   name = "multipass";
 
-  meta.maintainers = [ lib.maintainers.jnsgruk ];
+  meta.maintainers = [ ];
 
   nodes.machine =
     { lib, ... }:
diff --git a/pkgs/by-name/mu/multipass/package.nix b/pkgs/by-name/mu/multipass/package.nix
index 00eab89420b3..eed8aac15206 100644
--- a/pkgs/by-name/mu/multipass/package.nix
+++ b/pkgs/by-name/mu/multipass/package.nix
@@ -22,7 +22,7 @@ let
   commonMeta = {
     homepage = "https://multipass.run";
     license = lib.licenses.gpl3Plus;
-    maintainers = with lib.maintainers; [ jnsgruk ];
+    maintainers = with lib.maintainers; [ ];
     platforms = [ "x86_64-linux" ];
   };
 
