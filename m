From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] docker: 29.9.3 -> 29.10.1
Date: Thu, 03 Dec 2026 17:25:25 +0000
Message-ID: <597124.patch.9ab1fb07a5a3@nixpkgs.nixlore.dev>
In-Reply-To: <597124@nixpkgs.nixlore.dev>
References: <597124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597124/commits/9ab1fb07a5a38f6c639c7e7fcf240b9f6d1c34c6
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://docs.docker.com/engine/release-notes/29/

(cherry picked from commit edbdc6761ee67e3f6cd552eec90ccf340c7be24c)
---
 pkgs/applications/virtualization/docker/default.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/applications/virtualization/docker/default.nix b/pkgs/applications/virtualization/docker/default.nix
index b7f22dcac4a4..499e4e243224 100644
--- a/pkgs/applications/virtualization/docker/default.nix
+++ b/pkgs/applications/virtualization/docker/default.nix
@@ -440,16 +440,16 @@ in
 
   docker_29 =
     let
-      version = "29.9.3";
+      version = "29.10.1";
     in
     callPackage dockerGen {
       inherit version;
       cliRev = "v${version}";
-      cliHash = "sha256-Wb1JRfML8olvQtOoMbcBwFsYKnejX5k6JH+tfXSPRAI=";
+      cliHash = "sha256-bTOrXDoN+wGCIsPyglxQby9Ix7E7HW+/tzo1MRLvjxE=";
       mobyRev = "docker-v${version}";
-      mobyHash = "sha256-xtLqR9pOw53vlKE0E+1wVrRgV0ag22A94NXq/FUqW6A=";
-      runcRev = "v1.5.2";
-      runcHash = "sha256-DOEnEK/1KlMCzJHW5bWCVChfBUzWOgbgPJn7GMatwAc=";
+      mobyHash = "sha256-Eww36dviOrGxWTY4t66eEvGc4bONzr3Y/o22lKI6yhU=";
+      runcRev = "v1.5.3";
+      runcHash = "sha256-4BbLZtIjX1UXDHTbi5dH9MhtGmGDVTzMztOiIZolrZk=";
       containerdRev = "v2.4.2";
       containerdHash = "sha256-RP1qn/dlfVCAwe3ZxASStzGZmuYwdUVwfPGG8XByNNk=";
       tiniRev = "369448a167e8b3da4ca5bca0b3307500c3371828";
