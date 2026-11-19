From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mesa: 26.3.0 -> 26.3.1
Date: Thu, 19 Nov 2026 06:45:22 +0000
Message-ID: <590250.patch.bc8ee76c3592@nixpkgs.nixlore.dev>
In-Reply-To: <590250@nixpkgs.nixlore.dev>
References: <590250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590250/commits/bc8ee76c359236f7edf8d9c86b157232623ddcf4
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://gitlab.freedesktop.org/mesa/mesa/-/compare/mesa-26.3.0...26.3.1

Changelog: https://docs.mesa3d.org/relnotes/26.3.1.html
---
 pkgs/development/libraries/mesa/common.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/mesa/common.nix b/pkgs/development/libraries/mesa/common.nix
index 8bf0d64946ed..4ababa7258fa 100644
--- a/pkgs/development/libraries/mesa/common.nix
+++ b/pkgs/development/libraries/mesa/common.nix
@@ -5,14 +5,14 @@
 # nix build .#legacyPackages.aarch64-darwin.mesa
 rec {
   pname = "mesa";
-  version = "26.3.0";
+  version = "26.3.1";
 
   src = fetchFromGitLab {
     domain = "gitlab.freedesktop.org";
     owner = "mesa";
     repo = "mesa";
     rev = "mesa-${version}";
-    hash = "sha256-3zDo+E/NFjS5qgKiyoTdfSClhaI2TC9M2JEVHzxt+NY=";
+    hash = "sha256-wOftyyAhQT/gtCZrmVPnqkSPvUKJlSExTe0++5MZj44=";
   };
 
   meta = {
