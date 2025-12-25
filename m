From: "magicquark" <198001825+magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] icemon: enable building of man pages
Date: Thu, 25 Dec 2025 00:28:26 +0000
Message-ID: <473966.patch.6fbf82267170@nixpkgs.nixlore.dev>
In-Reply-To: <473966@nixpkgs.nixlore.dev>
References: <473966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473966/commits/6fbf82267170e44eb6cda9cd65e7ec3470d89ba2
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 00e7e2594d5660069e98f5d84e4efd3599094900)
---
 pkgs/by-name/ic/icemon/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ic/icemon/package.nix b/pkgs/by-name/ic/icemon/package.nix
index 5ee2efba8036..41d872b6c3a0 100644
--- a/pkgs/by-name/ic/icemon/package.nix
+++ b/pkgs/by-name/ic/icemon/package.nix
@@ -1,6 +1,7 @@
 {
   lib,
   stdenv,
+  asciidoc,
   fetchFromGitHub,
   cmake,
   extra-cmake-modules,
@@ -24,6 +25,7 @@ stdenv.mkDerivation (finalAttrs: {
   };
 
   nativeBuildInputs = [
+    asciidoc
     cmake
     extra-cmake-modules
     qt6.wrapQtAppsHook
