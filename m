From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.hyprland-state: 0.4.4 -> 0.4.7
Date: Tue, 01 Sep 2026 00:28:51 +0000
Message-ID: <558632.patch.39f9ec70191e@nixpkgs.nixlore.dev>
In-Reply-To: <558632@nixpkgs.nixlore.dev>
References: <558632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558632/commits/39f9ec70191e26b2f5c92d7704286799e1834589
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/hyprland-state/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/hyprland-state/default.nix b/pkgs/development/python-modules/hyprland-state/default.nix
index 5087734434bf..4576bce398e7 100644
--- a/pkgs/development/python-modules/hyprland-state/default.nix
+++ b/pkgs/development/python-modules/hyprland-state/default.nix
@@ -12,14 +12,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "hyprland-state";
-  version = "0.4.4";
+  version = "0.4.7";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "BlueManCZ";
     repo = "hyprland-state";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Vb6LIH3DC/6/mbh3Bji/qpil5r0Xp+WiELQ+rL+S6UU=";
+    hash = "sha256-XeD01ER5PDGFqdYerx0OlWXtn0WEUVwspwObWscz6W8=";
   };
 
   build-system = [ hatchling ];
