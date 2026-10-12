From: "Dmitry Bogatov" <kaction.cc@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] treefmt: sha256 -> hash for fetchFromCodeberg
Date: Mon, 12 Oct 2026 03:36:42 +0000
Message-ID: <573057.patch.f8f2bc3a8613@nixpkgs.nixlore.dev>
In-Reply-To: <573057@nixpkgs.nixlore.dev>
References: <573057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573057/commits/f8f2bc3a8613e466b41c900c754320c92d2b04f0
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/captive-browser/package.nix | 2 +-
 pkgs/by-name/vp/vpv/package.nix             | 2 +-
 pkgs/by-name/xm/xmppc/package.nix           | 2 +-
 3 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ca/captive-browser/package.nix b/pkgs/by-name/ca/captive-browser/package.nix
index 5ecf8753ced0..0b17575e6a67 100644
--- a/pkgs/by-name/ca/captive-browser/package.nix
+++ b/pkgs/by-name/ca/captive-browser/package.nix
@@ -12,7 +12,7 @@ buildGoModule (finalAttrs: {
     owner = "pakus";
     repo = "captive-browser";
     rev = "ca6f74e132ecf298c87936d4c946fd551aefbbf7";
-    sha256 = "sha256-wojx28GFg9whfkNxUbOVDVNHp8M7SLsmRBTP/Jh8nLQ=";
+    hash = "sha256-wojx28GFg9whfkNxUbOVDVNHp8M7SLsmRBTP/Jh8nLQ=";
   };
 
   vendorHash = "sha256-8FMFgCJUTalJ45GR5UnyXqN6s0gVFtiy6zjugbngDYQ=";
diff --git a/pkgs/by-name/vp/vpv/package.nix b/pkgs/by-name/vp/vpv/package.nix
index 17e9c0172cde..309312552bbe 100644
--- a/pkgs/by-name/vp/vpv/package.nix
+++ b/pkgs/by-name/vp/vpv/package.nix
@@ -23,7 +23,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "kidanger";
     repo = "vpv";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-S7+o2tPo5jvSHqm4S3wIzF2eRNZmMEZJcYV2tNLNPko=";
+    hash = "sha256-S7+o2tPo5jvSHqm4S3wIzF2eRNZmMEZJcYV2tNLNPko=";
   };
 
   cargoRoot = "src/fuzzy-finder";
diff --git a/pkgs/by-name/xm/xmppc/package.nix b/pkgs/by-name/xm/xmppc/package.nix
index 5778b311e236..588a0633ff7d 100644
--- a/pkgs/by-name/xm/xmppc/package.nix
+++ b/pkgs/by-name/xm/xmppc/package.nix
@@ -18,7 +18,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "Anoxinon_e.V.";
     repo = "xmppc";
     rev = finalAttrs.version;
-    sha256 = "07cy3j4g7vycagdiva3dqb59361lw7s5f2yydpczmyih29v7hkm8";
+    hash = "sha256-qE54dhIw+vrZbd4LV/ThNJiRysJtqB3bU8zv84gcnh0=";
   };
 
   nativeBuildInputs = [
