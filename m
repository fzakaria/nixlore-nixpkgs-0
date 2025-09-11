From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] kdePackages: clean up unused fetchpatch arguments
Date: Thu, 11 Sep 2025 06:50:12 +0000
Message-ID: <441981.patch.124a47214b7b@nixpkgs.nixlore.dev>
In-Reply-To: <441981@nixpkgs.nixlore.dev>
References: <441981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441981/commits/124a47214b7b84642b99b08e9ce59b0f011ed409
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/kde/frameworks/kirigami/default.nix | 1 -
 pkgs/kde/misc/ktextaddons/default.nix    | 1 -
 pkgs/kde/plasma/kwin/default.nix         | 1 -
 3 files changed, 3 deletions(-)

diff --git a/pkgs/kde/frameworks/kirigami/default.nix b/pkgs/kde/frameworks/kirigami/default.nix
index 608b405cebe0..83edf8c52654 100644
--- a/pkgs/kde/frameworks/kirigami/default.nix
+++ b/pkgs/kde/frameworks/kirigami/default.nix
@@ -1,6 +1,5 @@
 {
   stdenv,
-  fetchpatch,
   mkKdeDerivation,
   qtsvg,
   qttools,
diff --git a/pkgs/kde/misc/ktextaddons/default.nix b/pkgs/kde/misc/ktextaddons/default.nix
index d5976aa08f9e..58c8edb0a5fc 100644
--- a/pkgs/kde/misc/ktextaddons/default.nix
+++ b/pkgs/kde/misc/ktextaddons/default.nix
@@ -2,7 +2,6 @@
   lib,
   mkKdeDerivation,
   fetchurl,
-  fetchpatch,
   qtspeech,
   qttools,
   kxmlgui,
diff --git a/pkgs/kde/plasma/kwin/default.nix b/pkgs/kde/plasma/kwin/default.nix
index 94a7ded1cf43..a7aef2545865 100644
--- a/pkgs/kde/plasma/kwin/default.nix
+++ b/pkgs/kde/plasma/kwin/default.nix
@@ -1,5 +1,4 @@
 {
-  fetchpatch,
   mkKdeDerivation,
   pkg-config,
   qtquick3d,
