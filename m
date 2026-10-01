From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mesa: 26.2.3 -> 26.2.4
Date: Thu, 01 Oct 2026 16:45:55 +0000
Message-ID: <569089.patch.fec112a6dc80@nixpkgs.nixlore.dev>
In-Reply-To: <569089@nixpkgs.nixlore.dev>
References: <569089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569089/commits/fec112a6dc807b85247aab6bdbae0aa3e88a677e
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://gitlab.freedesktop.org/mesa/mesa/-/compare/mesa-26.2.3...26.2.4

Changelog: https://docs.mesa3d.org/relnotes/26.2.4.html
---
 pkgs/development/libraries/mesa/common.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/mesa/common.nix b/pkgs/development/libraries/mesa/common.nix
index 4a69b2f75a05..3415f1dbe26a 100644
--- a/pkgs/development/libraries/mesa/common.nix
+++ b/pkgs/development/libraries/mesa/common.nix
@@ -5,14 +5,14 @@
 # nix build .#legacyPackages.aarch64-darwin.mesa
 rec {
   pname = "mesa";
-  version = "26.2.3";
+  version = "26.2.4";
 
   src = fetchFromGitLab {
     domain = "gitlab.freedesktop.org";
     owner = "mesa";
     repo = "mesa";
     rev = "mesa-${version}";
-    hash = "sha256-vhoX4anFe68PNpkOsdtme1fnGSCmKit+dyNYq6ox9AM=";
+    hash = "sha256-H5hBOkFhRJJQ/D3ZPzWNM81aqkW5oSlHMxbR9jK//XQ=";
   };
 
   meta = {
