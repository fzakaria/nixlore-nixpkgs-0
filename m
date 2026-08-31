From: "coolcuber" <rpgeorg@clemson.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hypr: fix version; enable strictDeps, structuredAttrs
Date: Mon, 31 Aug 2026 22:04:20 +0000
Message-ID: <558595.patch.6d75a6a168b1@nixpkgs.nixlore.dev>
In-Reply-To: <558595@nixpkgs.nixlore.dev>
References: <558595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558595/commits/6d75a6a168b1c31900aea358f814de53e7ba932a
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/window-managers/hyprwm/hypr/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/window-managers/hyprwm/hypr/default.nix b/pkgs/applications/window-managers/hyprwm/hypr/default.nix
index 4aa1d9559d3b..cd4c5113e79e 100644
--- a/pkgs/applications/window-managers/hyprwm/hypr/default.nix
+++ b/pkgs/applications/window-managers/hyprwm/hypr/default.nix
@@ -22,7 +22,10 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "hypr";
-  version = "unstable-2023-01-26";
+  version = "1.1.3-unstable-2023-01-26";
+
+  strictDeps = true;
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "hyprwm";
