From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nix-eval-jobs: 2.35.2 -> 2.35.3
Date: Mon, 14 Sep 2026 08:42:44 +0000
Message-ID: <563134.patch.5c5a40f38bea@nixpkgs.nixlore.dev>
In-Reply-To: <563134@nixpkgs.nixlore.dev>
References: <563134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563134/commits/5c5a40f38bea1eecb5ea78f7f9560c474d8ecaa6
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/NixOS/nix-eval-jobs/compare/v2.35.2...v2.35.3
---
 pkgs/tools/package-management/nix-eval-jobs/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/package-management/nix-eval-jobs/default.nix b/pkgs/tools/package-management/nix-eval-jobs/default.nix
index 134b1b7ff0b0..46c271efe841 100644
--- a/pkgs/tools/package-management/nix-eval-jobs/default.nix
+++ b/pkgs/tools/package-management/nix-eval-jobs/default.nix
@@ -5,6 +5,7 @@
   meson,
   ninja,
   curl,
+  mimalloc,
   nlohmann_json,
   pkg-config,
   stdenv,
@@ -12,18 +13,19 @@
 }:
 stdenv.mkDerivation rec {
   pname = "nix-eval-jobs";
-  version = "2.35.2";
+  version = "2.35.3";
 
   src = fetchFromGitHub {
     owner = "NixOS";
     repo = "nix-eval-jobs";
     tag = "v${version}";
-    hash = "sha256-qHxk1wVKqz/UMtVC14ugkhySbqYcRQbwobyeO/fhAf0=";
+    hash = "sha256-Ig1h/+qL5sj60fWiy44kQkXjapuff7vJXC9N0Ak8EkY=";
   };
 
   buildInputs = [
     boost
     curl
+    mimalloc
     nlohmann_json
     nixComponents.nix-store
     nixComponents.nix-fetchers
