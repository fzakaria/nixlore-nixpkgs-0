From: "Rohit1 Singh" <sinrohit@deshaw.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 003/100] dcgm: add sinrohit-desco as a maintainer
Date: Sun, 01 Feb 2026 07:40:01 +0000
Message-ID: <485860.patch.77f317623f8f@nixpkgs.nixlore.dev>
In-Reply-To: <485860@nixpkgs.nixlore.dev>
References: <485860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485860/commits/77f317623f8f0eb14a895113d89e1c5dc71b12e8
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix  | 6 ++++++
 pkgs/by-name/dc/dcgm/package.nix | 1 +
 2 files changed, 7 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index c9308ac73275..e41a435308a6 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -24476,6 +24476,12 @@
     github = "Sinjin2300";
     githubId = 35543336;
   };
+  sinrohit-desco = {
+    email = "rohit1.singh@deshaw.com";
+    github = "sinrohit-desco";
+    githubId = 207977821;
+    name = "Rohit Singh";
+  };
   sioodmy = {
     name = "Antoni Sokołowski";
     github = "sioodmy";
diff --git a/pkgs/by-name/dc/dcgm/package.nix b/pkgs/by-name/dc/dcgm/package.nix
index de95cb179d48..fd5d36113243 100644
--- a/pkgs/by-name/dc/dcgm/package.nix
+++ b/pkgs/by-name/dc/dcgm/package.nix
@@ -173,6 +173,7 @@ stdenv.mkDerivation {
     maintainers = with lib.maintainers; [
       de11n
       despsyched
+      sinrohit-desco
     ];
     mainProgram = "dcgmi";
     platforms = lib.platforms.linux;
