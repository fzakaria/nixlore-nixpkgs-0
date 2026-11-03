From: "Jost Alemann" <alemann@posteo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/13] lazygit: 0.61.1 -> 0.62.0
Date: Tue, 03 Nov 2026 19:01:07 +0000
Message-ID: <582794.patch.8aa7df25f67e@nixpkgs.nixlore.dev>
In-Reply-To: <582794@nixpkgs.nixlore.dev>
References: <582794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582794/commits/8aa7df25f67e8e6ae961083b6d18ad1d4c757bc2
X-GitHub-Login: eduhoribe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/jesseduffield/lazygit/releases/tag/v0.62.0
Diff: https://github.com/jesseduffield/lazygit/compare/v0.61.1...v0.62.0
(cherry picked from commit e362166812da18064f175211210adb7e016719bb)
---
 pkgs/by-name/la/lazygit/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/la/lazygit/package.nix b/pkgs/by-name/la/lazygit/package.nix
index beec696add34..bcbcc9335b47 100644
--- a/pkgs/by-name/la/lazygit/package.nix
+++ b/pkgs/by-name/la/lazygit/package.nix
@@ -8,13 +8,13 @@
 }:
 buildGoModule (finalAttrs: {
   pname = "lazygit";
-  version = "0.61.1";
+  version = "0.62.0";
 
   src = fetchFromGitHub {
     owner = "jesseduffield";
     repo = "lazygit";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-sFmOHsYs39i4mSH/CnetWFBQBviv5QsP0qfCSkaEJZE=";
+    hash = "sha256-D0Sg6FnbashNYTxM2HymJfRR8Ozric2c/IHnHKXuC+0=";
   };
 
   vendorHash = null;
