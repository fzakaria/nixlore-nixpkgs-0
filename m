From: "klea" <klea@iwnp.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hypr: fix invalid unstable version scheme
Date: Mon, 31 Aug 2026 08:52:14 +0000
Message-ID: <558300.patch.9d2639c9c32b@nixpkgs.nixlore.dev>
In-Reply-To: <558300@nixpkgs.nixlore.dev>
References: <558300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558300/commits/9d2639c9c32b584ed2d93dc45f473afeead0b3cd
X-GitHub-Login: notklea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As part of https://github.com/NixOS/nixpkgs/issues/541820
---
 pkgs/applications/window-managers/hyprwm/hypr/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/window-managers/hyprwm/hypr/default.nix b/pkgs/applications/window-managers/hyprwm/hypr/default.nix
index 4aa1d9559d3b..999d5b04f6c7 100644
--- a/pkgs/applications/window-managers/hyprwm/hypr/default.nix
+++ b/pkgs/applications/window-managers/hyprwm/hypr/default.nix
@@ -22,7 +22,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "hypr";
-  version = "unstable-2023-01-26";
+  version = "1.1.3-unstable-2023-01-26";
 
   src = fetchFromGitHub {
     owner = "hyprwm";
