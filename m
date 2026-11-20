From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rustypaste: 0.18.1 -> 0.18.2
Date: Fri, 20 Nov 2026 23:57:41 +0000
Message-ID: <591080.patch.c5e70684ccfb@nixpkgs.nixlore.dev>
In-Reply-To: <591080@nixpkgs.nixlore.dev>
References: <591080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591080/commits/c5e70684ccfbdfac312551088d5189fccd47177f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ru/rustypaste/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ru/rustypaste/package.nix b/pkgs/by-name/ru/rustypaste/package.nix
index 00b61407fecc..c2464d18521e 100644
--- a/pkgs/by-name/ru/rustypaste/package.nix
+++ b/pkgs/by-name/ru/rustypaste/package.nix
@@ -8,16 +8,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "rustypaste";
-  version = "0.18.1";
+  version = "0.18.2";
 
   src = fetchFromGitHub {
     owner = "orhun";
     repo = "rustypaste";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-K8hFpIPk53N4yrA7Q5HvRmEtUw03Z7syhtmJ17epaQM=";
+    hash = "sha256-0rS7JGJeyC6smmR4BHHx/s0Pl8YY3vJy10X+0MYPdV8=";
   };
 
-  cargoHash = "sha256-PsjQ6or7ID74U60E56g+wOLWy04e28lXiS1Q/mbaSZM=";
+  cargoHash = "sha256-8o6SsGyi0O15lGOaBHe8ggdJnRAKJNLmc4as2R57FaQ=";
 
   nativeBuildInputs = [ pkg-config ];
 
