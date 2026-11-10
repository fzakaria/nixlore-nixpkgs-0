From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hyprland-activewindow: 1.0.5 -> 2.0.0
Date: Tue, 10 Nov 2026 00:26:59 +0000
Message-ID: <585803.patch.82c6049aa053@nixpkgs.nixlore.dev>
In-Reply-To: <585803@nixpkgs.nixlore.dev>
References: <585803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585803/commits/82c6049aa0532e1935ab2018435512c6fe0b59b5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hy/hyprland-activewindow/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/hy/hyprland-activewindow/package.nix b/pkgs/by-name/hy/hyprland-activewindow/package.nix
index 0901d78cdc36..b9c1ea25b367 100644
--- a/pkgs/by-name/hy/hyprland-activewindow/package.nix
+++ b/pkgs/by-name/hy/hyprland-activewindow/package.nix
@@ -6,16 +6,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "hyprland-activewindow";
-  version = "1.0.5";
+  version = "2.0.0";
 
   src = fetchFromGitHub {
     owner = "FieldOfClay";
     repo = "hyprland-activewindow";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-oH3BsS0KqnNdYe7HWHlfRSiUJx+vC3IveN+mcEgwZLs=";
+    hash = "sha256-8bwZHagwROdIF6jvEf9AGhsXHgSypfldqxhVCaPlnY0=";
   };
 
-  cargoHash = "sha256-mvmjXzHyCegZhZYVod7Hb7Ot0Vwen78fujMCRvWv/uA=";
+  cargoHash = "sha256-20unJ0aZ2KnT74dvgs/oiXZ6mZET0aFfxRjDhzG/1Gk=";
 
   meta = {
     description = "Multi-monitor-aware Hyprland workspace widget helper";
