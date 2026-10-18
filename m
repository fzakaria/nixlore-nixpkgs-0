From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] docker: 29.8.2 -> 29.9.1
Date: Sun, 18 Oct 2026 04:07:48 +0000
Message-ID: <575483.patch.3d3fbeba5e45@nixpkgs.nixlore.dev>
In-Reply-To: <575483@nixpkgs.nixlore.dev>
References: <575483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575483/commits/3d3fbeba5e4513a3d66ed52a9d0ef8a95e9c6465
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/virtualization/docker/default.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/applications/virtualization/docker/default.nix b/pkgs/applications/virtualization/docker/default.nix
index c56baecef7c4..7c7d22d6c579 100644
--- a/pkgs/applications/virtualization/docker/default.nix
+++ b/pkgs/applications/virtualization/docker/default.nix
@@ -426,18 +426,18 @@ in
 
   docker_29 =
     let
-      version = "29.8.2";
+      version = "29.9.1";
     in
     callPackage dockerGen {
       inherit version;
       cliRev = "v${version}";
-      cliHash = "sha256-d8wZ9F1bsmS4rwQP3KDi65bZQiybpaKcXFdKGwhgavk=";
+      cliHash = "sha256-VPFDP86mR2hvGVyVN2jfcG1yQK1B9Rzagjbjp/eSZn8=";
       mobyRev = "docker-v${version}";
-      mobyHash = "sha256-SRMl6jRWIznKYpb+Hw8uvfB26LgUBh9qRGHbPTueMl4=";
+      mobyHash = "sha256-HG4lS0ltOLQJJGbei2soA08sj+fG0zgZI8YBVocMb5s=";
       runcRev = "v1.5.2";
       runcHash = "sha256-DOEnEK/1KlMCzJHW5bWCVChfBUzWOgbgPJn7GMatwAc=";
-      containerdRev = "v2.3.6";
-      containerdHash = "sha256-kpX4c/K3UM0uFvxPvoA0oKTNel4WpjYb09XuYxStT2A=";
+      containerdRev = "v2.4.2";
+      containerdHash = "sha256-RP1qn/dlfVCAwe3ZxASStzGZmuYwdUVwfPGG8XByNNk=";
       tiniRev = "369448a167e8b3da4ca5bca0b3307500c3371828";
       tiniHash = "sha256-jCBNfoJAjmcTJBx08kHs+FmbaU82CbQcf0IVjd56Nuw=";
     };
