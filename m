From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.hyprland-monitors: 0.9.2 -> 0.10.0
Date: Wed, 09 Dec 2026 12:31:43 +0000
Message-ID: <599807.patch.f460daf7a0ed@nixpkgs.nixlore.dev>
In-Reply-To: <599807@nixpkgs.nixlore.dev>
References: <599807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599807/commits/f460daf7a0ed7cdbbe32aaf80e62961e278bb6d0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/hyprland-monitors/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/hyprland-monitors/default.nix b/pkgs/development/python-modules/hyprland-monitors/default.nix
index 3f73a3e27697..ad1a2094b235 100644
--- a/pkgs/development/python-modules/hyprland-monitors/default.nix
+++ b/pkgs/development/python-modules/hyprland-monitors/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "hyprland-monitors";
-  version = "0.9.2";
+  version = "0.10.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "BlueManCZ";
     repo = "hyprland-monitors";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-V6v3Sgn10A4dVqFLDXDgCye71Dd7YVGvg7oKr8/g6/w=";
+    hash = "sha256-jbRyCPFTuxEoC2yTNfSajDHn3RccljE3L+gk4sSuE74=";
   };
 
   build-system = [ hatchling ];
