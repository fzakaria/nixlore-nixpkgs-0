From: "Rohit1 Singh" <sinrohit@deshaw.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] dcgm: add sinrohit-desco as a maintainer
Date: Wed, 28 Jan 2026 08:47:42 +0000
Message-ID: <484663.patch.6a3cc91491a9@nixpkgs.nixlore.dev>
In-Reply-To: <484663@nixpkgs.nixlore.dev>
References: <484663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484663/commits/6a3cc91491a9cfd51e7ef446f2fac4e32b2d8505
X-GitHub-Login: sinrohit-desco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix  | 6 ++++++
 pkgs/by-name/dc/dcgm/package.nix | 1 +
 2 files changed, 7 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 752bb5a64c63..79190de905d0 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -24478,6 +24478,12 @@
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
