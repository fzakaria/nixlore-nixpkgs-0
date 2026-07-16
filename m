From: "Nakul S." <nakulsodhi@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mesa: 26.1.4 -> 26.1.5
Date: Thu, 16 Jul 2026 02:27:36 +0000
Message-ID: <542441.patch.fb0142357e30@nixpkgs.nixlore.dev>
In-Reply-To: <542441@nixpkgs.nixlore.dev>
References: <542441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542441/commits/fb0142357e305d6a361a77ef5018891ec8da8b5f
X-GitHub-Login: ethernet-gravy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/mesa/common.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/mesa/common.nix b/pkgs/development/libraries/mesa/common.nix
index 28c2bb9f83d5..2e24b7e1e61c 100644
--- a/pkgs/development/libraries/mesa/common.nix
+++ b/pkgs/development/libraries/mesa/common.nix
@@ -5,14 +5,14 @@
 # nix build .#legacyPackages.aarch64-darwin.mesa
 rec {
   pname = "mesa";
-  version = "26.1.4";
+  version = "26.1.5";
 
   src = fetchFromGitLab {
     domain = "gitlab.freedesktop.org";
     owner = "mesa";
     repo = "mesa";
     rev = "mesa-${version}";
-    hash = "sha256-PiuqafeJY7aGvb/T8rksTgManWiH9tjxbsi/W1vlFDM=";
+    hash = "sha256-7p0WyvVF6QHDmYjYvacR2MJjRDNNHYG5YGuPZb+hcTg=";
   };
 
   meta = {
