From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] docker: 29.8.1 -> 29.8.2
Date: Thu, 15 Oct 2026 08:07:53 +0000
Message-ID: <574345.patch.57bfd5a32808@nixpkgs.nixlore.dev>
In-Reply-To: <574345@nixpkgs.nixlore.dev>
References: <574345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574345/commits/57bfd5a32808a4940fc8c088a46fa1caaaeba18a
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 67579223ca6fc1b47b3c2a959a679ba776ccb165)
---
 .../applications/virtualization/docker/default.nix | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/applications/virtualization/docker/default.nix b/pkgs/applications/virtualization/docker/default.nix
index a4c52eff71b6..3e2c2dbbf820 100644
--- a/pkgs/applications/virtualization/docker/default.nix
+++ b/pkgs/applications/virtualization/docker/default.nix
@@ -424,18 +424,18 @@ in
 
   docker_29 =
     let
-      version = "29.8.1";
+      version = "29.8.2";
     in
     callPackage dockerGen {
       inherit version;
       cliRev = "v${version}";
-      cliHash = "sha256-xJ0UATkStx31/DHzmmXE0Srm9BYMY1RZ5rIz36kHesw=";
+      cliHash = "sha256-d8wZ9F1bsmS4rwQP3KDi65bZQiybpaKcXFdKGwhgavk=";
       mobyRev = "docker-v${version}";
-      mobyHash = "sha256-tyn738es5SBqVAVKv2tgj88c6WJbS13MDLVgi2eWsSc=";
-      runcRev = "v1.5.1";
-      runcHash = "sha256-N059CtWkenSXYksVu5Uh+sGodC+JHc91R56b+VoC96k=";
-      containerdRev = "v2.3.5";
-      containerdHash = "sha256-RIZxlXwgOizLVKr4XRIKAlUP19URolGp4J849hoQMSM=";
+      mobyHash = "sha256-SRMl6jRWIznKYpb+Hw8uvfB26LgUBh9qRGHbPTueMl4=";
+      runcRev = "v1.5.2";
+      runcHash = "sha256-DOEnEK/1KlMCzJHW5bWCVChfBUzWOgbgPJn7GMatwAc=";
+      containerdRev = "v2.3.6";
+      containerdHash = "sha256-kpX4c/K3UM0uFvxPvoA0oKTNel4WpjYb09XuYxStT2A=";
       tiniRev = "369448a167e8b3da4ca5bca0b3307500c3371828";
       tiniHash = "sha256-jCBNfoJAjmcTJBx08kHs+FmbaU82CbQcf0IVjd56Nuw=";
     };
