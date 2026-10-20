From: "Ali Alali alhammor" <alinader5525@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] spotlight: add mmknisali as maintainer
Date: Tue, 20 Oct 2026 12:56:29 +0000
Message-ID: <576391.patch.02b3dbaac059@nixpkgs.nixlore.dev>
In-Reply-To: <576391@nixpkgs.nixlore.dev>
References: <576391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576391/commits/02b3dbaac059483b27e404170f20718e969d9de3
X-GitHub-Login: mmknisali
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix       | 5 +++++
 pkgs/by-name/sp/spotlight/package.nix | 1 +
 2 files changed, 6 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 77c5d419719d..a367308720de 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -19745,6 +19745,11 @@
     githubId = 64036912;
     matrix = "@mmkaram:matrix.org";
   };
+  mmknisali = {
+    name = "Ali Alalialhammor";
+    github = "mmknisali";
+    githubId = 96299863;
+  };
   mmlb = {
     email = "i@m.mmlb.dev";
     github = "mmlb";
diff --git a/pkgs/by-name/sp/spotlight/package.nix b/pkgs/by-name/sp/spotlight/package.nix
index cd38b009b4c4..5028aea44203 100644
--- a/pkgs/by-name/sp/spotlight/package.nix
+++ b/pkgs/by-name/sp/spotlight/package.nix
@@ -143,6 +143,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     mainProgram = "spotlight";
     maintainers = [
       lib.maintainers.danny19862025
+      lib.maintainers.mmknisali
     ];
   };
 })
