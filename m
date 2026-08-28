From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] go_1_25: 1.25.13 -> 1.25.14
Date: Fri, 28 Aug 2026 16:00:10 +0000
Message-ID: <557440.patch.64520100d36a@nixpkgs.nixlore.dev>
In-Reply-To: <557440@nixpkgs.nixlore.dev>
References: <557440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557440/commits/64520100d36a0abbc4ddeb226257edc1b47c513f
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

changelog: https://go.dev/doc/devel/release#go1.25.minor
diff: https://github.com/golang/go/compare/go1.25.13...go1.25.14
(cherry picked from commit 72a867531d4e5bb044424b89d4bc84c731bf9579)
---
 pkgs/development/compilers/go/1.25.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/go/1.25.nix b/pkgs/development/compilers/go/1.25.nix
index 9930dd0af21b..9d23bb863e44 100644
--- a/pkgs/development/compilers/go/1.25.nix
+++ b/pkgs/development/compilers/go/1.25.nix
@@ -25,11 +25,11 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "go";
-  version = "1.25.13";
+  version = "1.25.14";
 
   src = fetchurl {
     url = "https://go.dev/dl/go${finalAttrs.version}.src.tar.gz";
-    hash = "sha256-HX4vcLHum5PH3478ynH1rcxqWXl6QzbC0QFxvUwXRhQ=";
+    hash = "sha256-noP0T1/ClzeIYbThbMaqEUvordeZP7POssUSOAqk1YI=";
   };
 
   strictDeps = true;
