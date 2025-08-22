From: "Ravi Peters" <r.y.peters@tudelft.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] maintainers: add ylannl
Date: Fri, 22 Aug 2025 10:23:50 +0000
Message-ID: <435845.patch.c663bae26f72@nixpkgs.nixlore.dev>
In-Reply-To: <435845@nixpkgs.nixlore.dev>
References: <435845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435845/commits/c663bae26f7217fd9e95880f376b785b68d14908
X-GitHub-Login: Ylannl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix  | 6 ++++++
 pkgs/by-name/cg/cgal/package.nix | 1 +
 2 files changed, 7 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index b145d74a83f9..c3da2a5e38a4 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -28110,6 +28110,12 @@
     githubId = 1311192;
     name = "Alexander Kiselyov";
   };
+  ylannl = {
+    email = "ravi@ylan.nl";
+    github = "ylannl";
+    githubId = 1742643;
+    name = "Ravi Peters";
+  };
   ylecornec = {
     email = "yves.stan.lecornec@tweag.io";
     github = "ylecornec";
diff --git a/pkgs/by-name/cg/cgal/package.nix b/pkgs/by-name/cg/cgal/package.nix
index f87d29f4f5eb..8a4af395fa99 100644
--- a/pkgs/by-name/cg/cgal/package.nix
+++ b/pkgs/by-name/cg/cgal/package.nix
@@ -41,6 +41,7 @@ stdenv.mkDerivation rec {
     maintainers = with lib.maintainers; [
       raskin
       drew-dirac
+      ylannl
     ];
   };
 }
