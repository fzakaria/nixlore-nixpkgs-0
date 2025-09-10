From: "Jon Seager" <jon@sgrs.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] homepage-dashboard: remove `jnsgruk` from maintainers
Date: Wed, 10 Sep 2025 13:47:43 +0000
Message-ID: <441778.patch.9a25139e8b4c@nixpkgs.nixlore.dev>
In-Reply-To: <441778@nixpkgs.nixlore.dev>
References: <441778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441778/commits/9a25139e8b4c00204a9bef84ea6df2bbb063d102
X-GitHub-Login: jnsgruk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/homepage-dashboard.nix             | 2 +-
 pkgs/by-name/ho/homepage-dashboard/package.nix | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/tests/homepage-dashboard.nix b/nixos/tests/homepage-dashboard.nix
index 0866e41ad4bf..35165f650e9d 100644
--- a/nixos/tests/homepage-dashboard.nix
+++ b/nixos/tests/homepage-dashboard.nix
@@ -1,7 +1,7 @@
 { lib, ... }:
 {
   name = "homepage-dashboard";
-  meta.maintainers = with lib.maintainers; [ jnsgruk ];
+  meta.maintainers = with lib.maintainers; [ ];
 
   nodes.machine = _: {
     services.homepage-dashboard = {
diff --git a/pkgs/by-name/ho/homepage-dashboard/package.nix b/pkgs/by-name/ho/homepage-dashboard/package.nix
index acde55ba10f7..6428c52261d6 100644
--- a/pkgs/by-name/ho/homepage-dashboard/package.nix
+++ b/pkgs/by-name/ho/homepage-dashboard/package.nix
@@ -111,7 +111,7 @@ stdenv.mkDerivation (finalAttrs: {
     mainProgram = "homepage";
     homepage = "https://gethomepage.dev";
     license = lib.licenses.gpl3;
-    maintainers = with lib.maintainers; [ jnsgruk ];
+    maintainers = with lib.maintainers; [ ];
     platforms = lib.platforms.all;
   };
 })
