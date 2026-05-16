From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] musescore: categorize arguments
Date: Sat, 16 May 2026 03:34:23 +0000
Message-ID: <520710.patch.831256aedb87@nixpkgs.nixlore.dev>
In-Reply-To: <520710@nixpkgs.nixlore.dev>
References: <520710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520710/commits/831256aedb87c2fed924b52daca19ea07445f1bb
X-GitHub-Login: Notarin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mu/musescore/package.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/mu/musescore/package.nix b/pkgs/by-name/mu/musescore/package.nix
index 089ca7242f11..c40e3bf26764 100644
--- a/pkgs/by-name/mu/musescore/package.nix
+++ b/pkgs/by-name/mu/musescore/package.nix
@@ -1,11 +1,15 @@
 {
-  stdenv,
   lib,
+  stdenv,
   fetchFromGitHub,
+
+  # nativeBuildInputs
   cmake,
   wrapGAppsHook3,
   pkg-config,
   ninja,
+
+  # buildInputs
   alsa-lib,
   alsa-plugins,
   freetype,
@@ -21,6 +25,8 @@
   libopus,
   tinyxml-2,
   kdePackages,
+
+  # passthru tests
   nixosTests,
 }:
 
