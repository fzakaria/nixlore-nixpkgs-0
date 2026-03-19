From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sketchybar-app-font: 2.0.55 -> 2.0.56
Date: Thu, 19 Mar 2026 09:30:00 +0000
Message-ID: <501270.patch.a744b34fffa6@nixpkgs.nixlore.dev>
In-Reply-To: <501270@nixpkgs.nixlore.dev>
References: <501270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501270/commits/a744b34fffa68ca80e80dafb1e0476ae9e8b9f07
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sk/sketchybar-app-font/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sk/sketchybar-app-font/package.nix b/pkgs/by-name/sk/sketchybar-app-font/package.nix
index 428e4c9a04d2..fe62431c0281 100644
--- a/pkgs/by-name/sk/sketchybar-app-font/package.nix
+++ b/pkgs/by-name/sk/sketchybar-app-font/package.nix
@@ -10,13 +10,13 @@
 }:
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "sketchybar-app-font";
-  version = "2.0.55";
+  version = "2.0.56";
 
   src = fetchFromGitHub {
     owner = "kvndrsslr";
     repo = "sketchybar-app-font";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Gr0+wPvVeRF4GztRPIsdOhknoq5xjaj8lcLnClIzZ/U=";
+    hash = "sha256-W1OUxk95b1HG3eVCi1ZguSqKzq6PUJr9NtJEYaZVA3M=";
   };
 
   pnpmDeps = fetchPnpmDeps {
