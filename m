From: "mulatta" <67085791+mulatta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] maintainers: add mulatta
Date: Tue, 13 Jan 2026 05:23:47 +0000
Message-ID: <479574.patch.07d099a2c4b3@nixpkgs.nixlore.dev>
In-Reply-To: <479574@nixpkgs.nixlore.dev>
References: <479574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479574/commits/07d099a2c4b37d51bbf49f6da4e65c0bfa853e21
X-GitHub-Login: mulatta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix      | 6 ++++++
 pkgs/by-name/ne/nextflow/package.nix | 1 +
 2 files changed, 7 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 44811202a450..6a8ae16e34be 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -18091,6 +18091,12 @@
     githubId = 220262;
     name = "Ion Mudreac";
   };
+  mulatta = {
+    email = "seungwon@mulatta.io";
+    github = "mulatta";
+    githubId = 67085791;
+    name = "Seungwon Lee";
+  };
   MulliganSecurity = {
     email = "mulligansecurity@riseup.net";
     github = "MulliganSecurity";
diff --git a/pkgs/by-name/ne/nextflow/package.nix b/pkgs/by-name/ne/nextflow/package.nix
index cd474294ad1a..394a95796d54 100644
--- a/pkgs/by-name/ne/nextflow/package.nix
+++ b/pkgs/by-name/ne/nextflow/package.nix
@@ -113,6 +113,7 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [
       Etjean
+      mulatta
     ];
     mainProgram = "nextflow";
     platforms = lib.platforms.unix;
