From: "sander" <sander@humilis.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mesa: 25.3.1 -> 25.3.2
Date: Thu, 18 Dec 2025 05:59:55 +0000
Message-ID: <471897.patch.62316128a6cd@nixpkgs.nixlore.dev>
In-Reply-To: <471897@nixpkgs.nixlore.dev>
References: <471897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471897/commits/62316128a6cd046b3add809d82185d9668fe89ab
X-GitHub-Login: sanderhollaar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/mesa/common.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/mesa/common.nix b/pkgs/development/libraries/mesa/common.nix
index 3baf30be2a1a..bd18ff5a79f2 100644
--- a/pkgs/development/libraries/mesa/common.nix
+++ b/pkgs/development/libraries/mesa/common.nix
@@ -5,14 +5,14 @@
 # nix build .#legacyPackages.x86_64-darwin.mesa .#legacyPackages.aarch64-darwin.mesa
 rec {
   pname = "mesa";
-  version = "25.3.1";
+  version = "25.3.2";
 
   src = fetchFromGitLab {
     domain = "gitlab.freedesktop.org";
     owner = "mesa";
     repo = "mesa";
     rev = "mesa-${version}";
-    hash = "sha256-ESaVKbAieCQcSs4WHyajSpBUWcHrldveXcb9PO63XWc=";
+    hash = "sha256-wvRKKSDA4QxLB4J7fLLZvEXl3xsPMIF21iHsgl0l5vg=";
   };
 
   meta = {
