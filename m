From: "Callie Cameron" <callie@calliecameron.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bats-assert: 2.1.0 -> 2.2.4
Date: Wed, 02 Sep 2026 07:41:20 +0000
Message-ID: <559030.patch.bd41942fe66b@nixpkgs.nixlore.dev>
In-Reply-To: <559030@nixpkgs.nixlore.dev>
References: <559030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559030/commits/bd41942fe66b0fe0ee02ff6de054b34839c250e0
X-GitHub-Login: calliecameron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ba/bats/libraries.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ba/bats/libraries.nix b/pkgs/by-name/ba/bats/libraries.nix
index 04ce140fd4f9..3d5467f32764 100644
--- a/pkgs/by-name/ba/bats/libraries.nix
+++ b/pkgs/by-name/ba/bats/libraries.nix
@@ -6,12 +6,12 @@
 {
   bats-assert = stdenv.mkDerivation (finalAttrs: {
     pname = "bats-assert";
-    version = "2.1.0";
+    version = "2.2.4";
     src = fetchFromGitHub {
       owner = "bats-core";
       repo = "bats-assert";
       rev = "v${finalAttrs.version}";
-      hash = "sha256-opgyrkqTwtnn/lUjMebbLfS/3sbI2axSusWd5i/5wm4=";
+      hash = "sha256-TmLCSYT9JyC09XxyfTa7Ls2aEFuwDkCiddwZxkg/8vc=";
     };
     dontBuild = true;
     installPhase = ''
