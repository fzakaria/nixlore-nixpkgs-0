From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mesa: 26.1.5 -> 26.1.8
Date: Thu, 20 Aug 2026 07:36:02 +0000
Message-ID: <554621.patch.f97555b51532@nixpkgs.nixlore.dev>
In-Reply-To: <554621@nixpkgs.nixlore.dev>
References: <554621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554621/commits/f97555b51532ba2168d1fc965699461499d4333f
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://gitlab.freedesktop.org/mesa/mesa/-/compare/mesa-26.1.5...26.1.8

Changelog: https://docs.mesa3d.org/relnotes/26.1.8.html

Not-cherry-picked-because: unstable is on 26.2
---
 pkgs/development/libraries/mesa/common.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/mesa/common.nix b/pkgs/development/libraries/mesa/common.nix
index 3fe523ae4a98..b395631e1681 100644
--- a/pkgs/development/libraries/mesa/common.nix
+++ b/pkgs/development/libraries/mesa/common.nix
@@ -5,14 +5,14 @@
 # nix build .#legacyPackages.x86_64-darwin.mesa .#legacyPackages.aarch64-darwin.mesa
 rec {
   pname = "mesa";
-  version = "26.1.5";
+  version = "26.1.8";
 
   src = fetchFromGitLab {
     domain = "gitlab.freedesktop.org";
     owner = "mesa";
     repo = "mesa";
     rev = "mesa-${version}";
-    hash = "sha256-7p0WyvVF6QHDmYjYvacR2MJjRDNNHYG5YGuPZb+hcTg=";
+    hash = "sha256-Jk0zrvHldnBii8A0lQBYdAqlwHcuAnySTsuzzhsi4GM=";
   };
 
   meta = {
