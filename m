From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] aw-watcher-window-wayland: 0-unstable-2026-06-29 -> 0-unstable-2026-11-24
Date: Tue, 01 Dec 2026 12:29:23 +0000
Message-ID: <596088.patch.5ddc141ead3a@nixpkgs.nixlore.dev>
In-Reply-To: <596088@nixpkgs.nixlore.dev>
References: <596088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596088/commits/5ddc141ead3ab094bee8f6dc026f6b62d020d47c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/aw/aw-watcher-window-wayland/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/aw/aw-watcher-window-wayland/package.nix b/pkgs/by-name/aw/aw-watcher-window-wayland/package.nix
index 15bc32e38af4..2f82dc13fde5 100644
--- a/pkgs/by-name/aw/aw-watcher-window-wayland/package.nix
+++ b/pkgs/by-name/aw/aw-watcher-window-wayland/package.nix
@@ -9,13 +9,13 @@
 }:
 rustPlatform.buildRustPackage {
   pname = "aw-watcher-window-wayland";
-  version = "0-unstable-2026-06-29";
+  version = "0-unstable-2026-11-24";
 
   src = fetchFromGitHub {
     owner = "ActivityWatch";
     repo = "aw-watcher-window-wayland";
-    rev = "24aecc62973a0bae784c7c4f3e179a50c989892b";
-    hash = "sha256-LJ+8snTq/l1Pstw686jxNSFaq3hXloWtODgh7+YsdwU=";
+    rev = "e7915715697efb6cc9b0de75da9f4e6a900615fd";
+    hash = "sha256-sRL27n0SGWHQvLHZz8BULuCFox6t9Jg50FcANat4HmQ=";
   };
 
   cargoHash = "sha256-WWT8tOrHPf5x3bXsVPt32VKut4qK+K8gickBfEc0zmk=";
