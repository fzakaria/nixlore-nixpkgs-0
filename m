From: "Deizuu" <120480615+Deizuu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] maintainers: add Deizuu
Date: Thu, 23 Jul 2026 22:34:01 +0000
Message-ID: <545062.patch.d449518d1490@nixpkgs.nixlore.dev>
In-Reply-To: <545062@nixpkgs.nixlore.dev>
References: <545062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545062/commits/d449518d1490c7cac950169a4e576ee7265f10da
X-GitHub-Login: Deizuu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix                    | 6 ++++++
 pkgs/by-name/ne/neural-amp-modeler-lv2/package.nix | 1 +
 2 files changed, 7 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index ed1f2c3b5540..557fd7c13f08 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -6801,6 +6801,12 @@
     github = "deinferno";
     githubId = 14363193;
   };
+  Deizuu = {
+    name = "Deizuu";
+    github = "Deizuu";
+    matrix = "@deizu:matrix.org";
+    githubId = 120480615;
+  };
   delafthi = {
     name = "Thierry Delafontaine";
     email = "delafthi@pm.me";
diff --git a/pkgs/by-name/ne/neural-amp-modeler-lv2/package.nix b/pkgs/by-name/ne/neural-amp-modeler-lv2/package.nix
index 3d9ad185c065..d19d944a863d 100644
--- a/pkgs/by-name/ne/neural-amp-modeler-lv2/package.nix
+++ b/pkgs/by-name/ne/neural-amp-modeler-lv2/package.nix
@@ -24,6 +24,7 @@ stdenv.mkDerivation (finalAttrs: {
     maintainers = [
       lib.maintainers.viraptor
       lib.maintainers.gabyx
+      lib.maintainers.Deizuu
     ];
     description = "Neural Amp Modeler LV2 plugin implementation";
     homepage = finalAttrs.src.meta.homepage;
