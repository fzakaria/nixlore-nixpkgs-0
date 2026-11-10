From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hyprland-workspaces: 2.0.4 -> 3.0.0
Date: Tue, 10 Nov 2026 00:27:40 +0000
Message-ID: <585804.patch.f03ba63d5163@nixpkgs.nixlore.dev>
In-Reply-To: <585804@nixpkgs.nixlore.dev>
References: <585804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585804/commits/f03ba63d5163b3300ba8fe03eb26679f9a94670c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hy/hyprland-workspaces/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/hy/hyprland-workspaces/package.nix b/pkgs/by-name/hy/hyprland-workspaces/package.nix
index 509145947d83..e29cf4bfec93 100644
--- a/pkgs/by-name/hy/hyprland-workspaces/package.nix
+++ b/pkgs/by-name/hy/hyprland-workspaces/package.nix
@@ -6,16 +6,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "hyprland-workspaces";
-  version = "2.0.4";
+  version = "3.0.0";
 
   src = fetchFromGitHub {
     owner = "FieldofClay";
     repo = "hyprland-workspaces";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-a5P99aSqhlZqClXAoaUNv/jmuM5duLDf+OzMeKGwDVI=";
+    hash = "sha256-4gYScRmoY54O7fOYSW29BBaCGuuKq+WyK97cWa2OaW0=";
   };
 
-  cargoHash = "sha256-UoL1b+T4z2hAl7GOga68qwAyCtm+Xo+AbyORmwvsqkw=";
+  cargoHash = "sha256-Saagyuzx2dTo0AiQitnVASLEbDZYZdhWLmwC3K2TDRI=";
 
   meta = {
     description = "Multi-monitor aware Hyprland workspace widget";
