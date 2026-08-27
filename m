From: "Username404-59" <w.iron.zombie@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] hyprproxlock: 0.1.1 -> 0.1.2
Date: Thu, 27 Aug 2026 22:54:47 +0000
Message-ID: <557192.patch.9b8594563864@nixpkgs.nixlore.dev>
In-Reply-To: <557192@nixpkgs.nixlore.dev>
References: <557192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557192/commits/9b85945638646dbecc48e915136bb303f41efb58
X-GitHub-Login: Username404-59
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hy/hyprproxlock/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/hy/hyprproxlock/package.nix b/pkgs/by-name/hy/hyprproxlock/package.nix
index 09f7cc346b95..b2a8a00a8c73 100644
--- a/pkgs/by-name/hy/hyprproxlock/package.nix
+++ b/pkgs/by-name/hy/hyprproxlock/package.nix
@@ -13,16 +13,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "hyprproxlock";
-  version = "0.1.1";
+  version = "0.1.2";
 
   src = fetchFromGitHub {
     owner = "Da4ndo";
     repo = "hyprproxlock";
     tag = finalAttrs.version;
-    hash = "sha256-EoMxYMQBRP1fDfUorrkrgKDrVI88Ctusp2+1a7tnSU0=";
+    hash = "sha256-v0EiUMOmyKyVwskit5Wp3lu0kwOscDbVgGldcP6xfek=";
   };
 
-  cargoHash = "sha256-rBZ3acHStmUzEU+lsFhNYvLVPeeZe6P+4OHyxHRe4CU=";
+  cargoHash = "sha256-jpLNgqwQq58M+mbPK4sdlm5Lf1Pgywr8A8Z1bEU3DOw=";
 
   nativeBuildInputs = [
     pkg-config
