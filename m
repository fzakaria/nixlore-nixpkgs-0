From: "Nakul S." <nakulsodhi@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mesa: 26.1.4 -> 26.1.5
Date: Thu, 16 Jul 2026 06:18:06 +0000
Message-ID: <542477.patch.f1565f623ac0@nixpkgs.nixlore.dev>
In-Reply-To: <542477@nixpkgs.nixlore.dev>
References: <542477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542477/commits/f1565f623ac02c43514e8e8dde6461a50c03d342
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit fb0142357e305d6a361a77ef5018891ec8da8b5f)
---
 pkgs/development/libraries/mesa/common.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/mesa/common.nix b/pkgs/development/libraries/mesa/common.nix
index 5e3bbf9d6131..3fe523ae4a98 100644
--- a/pkgs/development/libraries/mesa/common.nix
+++ b/pkgs/development/libraries/mesa/common.nix
@@ -5,14 +5,14 @@
 # nix build .#legacyPackages.x86_64-darwin.mesa .#legacyPackages.aarch64-darwin.mesa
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
