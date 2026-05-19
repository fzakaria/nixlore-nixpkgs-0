From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] docker-sbom: 0.6.1 -> 0.7.0
Date: Tue, 19 May 2026 18:49:37 +0000
Message-ID: <522027.patch.636a89aa5b8f@nixpkgs.nixlore.dev>
In-Reply-To: <522027@nixpkgs.nixlore.dev>
References: <522027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522027/commits/636a89aa5b8f914d1f6cb2dd412b56ffb43feb05
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/virtualization/docker/sbom.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/virtualization/docker/sbom.nix b/pkgs/applications/virtualization/docker/sbom.nix
index edf83d20307a..fddae391f7ed 100644
--- a/pkgs/applications/virtualization/docker/sbom.nix
+++ b/pkgs/applications/virtualization/docker/sbom.nix
@@ -7,13 +7,13 @@
 
 buildGoModule rec {
   pname = "docker-sbom";
-  version = "0.6.1";
+  version = "0.7.0";
 
   src = fetchFromGitHub {
     owner = "docker";
     repo = "sbom-cli-plugin";
     rev = "tags/v${version}";
-    hash = "sha256-i3gIogHb0oW/VDuZUo6LGBmvqs/XfMXjpvTTYeGCK7Q=";
+    hash = "sha256-aKEew/5T4cIc3KiWaBxqFqTki/QSnfSAroZ9iO+orUA=";
   };
 
   patches = [
