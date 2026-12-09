From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mesa: 26.3.1 -> 26.3.2
Date: Wed, 09 Dec 2026 17:17:04 +0000
Message-ID: <599936.patch.7c84703ecd31@nixpkgs.nixlore.dev>
In-Reply-To: <599936@nixpkgs.nixlore.dev>
References: <599936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599936/commits/7c84703ecd318913f75b6de6f8d7d88df8cf0eaa
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://gitlab.freedesktop.org/mesa/mesa/-/compare/mesa-26.3.1...26.3.2

Changelog: https://docs.mesa3d.org/relnotes/26.3.2.html
(cherry picked from commit b8407dc8783f5c20f566cb5292b7aa800d6c33e2)
---
 pkgs/development/libraries/mesa/common.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/mesa/common.nix b/pkgs/development/libraries/mesa/common.nix
index 4ababa7258fa..44001eb13531 100644
--- a/pkgs/development/libraries/mesa/common.nix
+++ b/pkgs/development/libraries/mesa/common.nix
@@ -5,14 +5,14 @@
 # nix build .#legacyPackages.aarch64-darwin.mesa
 rec {
   pname = "mesa";
-  version = "26.3.1";
+  version = "26.3.2";
 
   src = fetchFromGitLab {
     domain = "gitlab.freedesktop.org";
     owner = "mesa";
     repo = "mesa";
     rev = "mesa-${version}";
-    hash = "sha256-wOftyyAhQT/gtCZrmVPnqkSPvUKJlSExTe0++5MZj44=";
+    hash = "sha256-wPsP2RYGE27TbdrGFUAe6C8FUXP3L3uw7Qp4BEOzpCI=";
   };
 
   meta = {
