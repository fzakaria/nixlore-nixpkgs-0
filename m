From: "David Moody" <david.moody@scot.me.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add David-Moody
Date: Fri, 26 Jun 2026 17:20:10 +0000
Message-ID: <535746.patch.1f6deaff6d3c@nixpkgs.nixlore.dev>
In-Reply-To: <535746@nixpkgs.nixlore.dev>
References: <535746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535746/commits/1f6deaff6d3c8546398eadc710c3fb6fbcaf45e4
X-GitHub-Login: David-Moody
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix      | 6 ++++++
 pkgs/by-name/ne/nextflow/package.nix | 1 +
 2 files changed, 7 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index e8786b2f3c06..37009e640161 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -6289,6 +6289,12 @@
     github = "David-Kopczynski";
     githubId = 53194670;
   };
+  David-Moody = {
+    name = "David Moody";
+    email = "david.moody@scot.me.uk";
+    github = "David-Moody";
+    githubId = 63956662;
+  };
   david-sawatzke = {
     email = "d-nix@sawatzke.dev";
     github = "david-sawatzke";
diff --git a/pkgs/by-name/ne/nextflow/package.nix b/pkgs/by-name/ne/nextflow/package.nix
index 0567008ed940..8645b5d6f39e 100644
--- a/pkgs/by-name/ne/nextflow/package.nix
+++ b/pkgs/by-name/ne/nextflow/package.nix
@@ -124,6 +124,7 @@ stdenv.mkDerivation (finalAttrs: {
     maintainers = with lib.maintainers; [
       Etjean
       mulatta
+      David-Moody
     ];
     mainProgram = "nextflow";
     platforms = lib.platforms.unix;
