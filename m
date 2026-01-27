From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] drone-runner-docker: 1.8.4 -> 1.8.5
Date: Tue, 27 Jan 2026 06:50:42 +0000
Message-ID: <484294.patch.6c0b0f0f0046@nixpkgs.nixlore.dev>
In-Reply-To: <484294@nixpkgs.nixlore.dev>
References: <484294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484294/commits/6c0b0f0f0046dd5180dde4e4235ded19305a016d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dr/drone-runner-docker/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/dr/drone-runner-docker/package.nix b/pkgs/by-name/dr/drone-runner-docker/package.nix
index 4536607a2f88..f88d2839d7a3 100644
--- a/pkgs/by-name/dr/drone-runner-docker/package.nix
+++ b/pkgs/by-name/dr/drone-runner-docker/package.nix
@@ -6,16 +6,16 @@
 
 buildGoModule rec {
   pname = "drone-runner-docker";
-  version = "1.8.4";
+  version = "1.8.5";
 
   src = fetchFromGitHub {
     owner = "drone-runners";
     repo = "drone-runner-docker";
     tag = "v${version}";
-    sha256 = "sha256-xJbmxoyL4Sb6YkkwgysGte44ZBKYHjc5QdYa+b62C/M=";
+    sha256 = "sha256-17i74U6PfOhvxdTeNrH0tQY/T46PMhRM/ggvE5BB0gY=";
   };
 
-  vendorHash = "sha256-KcNp3VdJ201oxzF0bLXY4xWHqHNz54ZrVSI96cfhU+k=";
+  vendorHash = "sha256-7iU7IE3lo8A3TO6LXF5D+/VEOTbfTJzWBFO0dycOSLs=";
 
   meta = {
     maintainers = [ ];
