From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] docker: 28.4.0 -> 28.5.0
Date: Fri, 03 Oct 2025 14:23:01 +0000
Message-ID: <448248.patch.eee11d2ed5b7@nixpkgs.nixlore.dev>
In-Reply-To: <448248@nixpkgs.nixlore.dev>
References: <448248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448248/commits/eee11d2ed5b7950b43c0055cf413bab3ad15f9e8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/virtualization/docker/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/virtualization/docker/default.nix b/pkgs/applications/virtualization/docker/default.nix
index 85c5d60af109..853fedd18759 100644
--- a/pkgs/applications/virtualization/docker/default.nix
+++ b/pkgs/applications/virtualization/docker/default.nix
@@ -407,12 +407,12 @@ in
 
   docker_28 =
     let
-      version = "28.4.0";
+      version = "28.5.0";
     in
     callPackage dockerGen {
       inherit version;
       cliRev = "v${version}";
-      cliHash = "sha256-SgePAc+GvjZgymu7VA2whwIFEYAfMVUz9G0ppxeOi7M=";
+      cliHash = "sha256-c2a+TqEmssxD8G0AbCVxZAmCe975DhNG+XPAaTc8u4s=";
       mobyRev = "v${version}";
       mobyHash = "sha256-hiuwdemnjhi/622xGcevG4rTC7C+DyUijE585a9APSM=";
       runcRev = "v1.3.0";
