From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] love_{0_10,11}: drop unused `libdevil` dependency
Date: Tue, 16 Sep 2025 16:03:04 +0000
Message-ID: <443479.patch.f7be490488ba@nixpkgs.nixlore.dev>
In-Reply-To: <443479@nixpkgs.nixlore.dev>
References: <443479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443479/commits/f7be490488ba52da821e73f034f5bed9a40fe58f
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unused upstream since 2014; see
<https://github.com/love2d/love/commit/eca8c17a693e85635b043353e431dcb9d5012e75>.
---
 pkgs/development/interpreters/love/0.10.nix | 2 --
 pkgs/development/interpreters/love/11.nix   | 2 --
 2 files changed, 4 deletions(-)

diff --git a/pkgs/development/interpreters/love/0.10.nix b/pkgs/development/interpreters/love/0.10.nix
index dcb84a90da22..ef0ba19d8071 100644
--- a/pkgs/development/interpreters/love/0.10.nix
+++ b/pkgs/development/interpreters/love/0.10.nix
@@ -8,7 +8,6 @@
   libGL,
   openal,
   luajit,
-  libdevil,
   freetype,
   physfs,
   libmodplug,
@@ -46,7 +45,6 @@ stdenv.mkDerivation rec {
     libGL
     openal
     luajit
-    libdevil
     freetype
     physfs
     libmodplug
diff --git a/pkgs/development/interpreters/love/11.nix b/pkgs/development/interpreters/love/11.nix
index 981deff03127..f500ae7cc199 100644
--- a/pkgs/development/interpreters/love/11.nix
+++ b/pkgs/development/interpreters/love/11.nix
@@ -8,7 +8,6 @@
   libGL,
   openal,
   luajit,
-  libdevil,
   freetype,
   physfs,
   libmodplug,
@@ -46,7 +45,6 @@ stdenv.mkDerivation rec {
     libGL
     openal
     luajit
-    libdevil
     freetype
     physfs
     libmodplug
