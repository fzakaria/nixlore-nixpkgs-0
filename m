From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] greptimedb: 1.1.4 -> 1.2.1
Date: Thu, 15 Oct 2026 18:59:21 +0000
Message-ID: <574558.patch.faaa6d85c249@nixpkgs.nixlore.dev>
In-Reply-To: <574558@nixpkgs.nixlore.dev>
References: <574558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574558/commits/faaa6d85c249f9d0de34cc3ce5f15200633f812a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gr/greptimedb/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gr/greptimedb/package.nix b/pkgs/by-name/gr/greptimedb/package.nix
index da5300275cf8..d5a8e95532b6 100644
--- a/pkgs/by-name/gr/greptimedb/package.nix
+++ b/pkgs/by-name/gr/greptimedb/package.nix
@@ -12,7 +12,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "greptimedb";
-  version = "1.1.4";
+  version = "1.2.1";
 
   __structuredAttrs = true;
 
@@ -20,10 +20,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "GreptimeTeam";
     repo = "greptimedb";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-+Qb3cyvGrUhi3nBbEUoG2jJyYHFcTSIg34E6ZiI+weY=";
+    hash = "sha256-hE4hQ3NR0UPVghQv84jdpV+xeWpapxWfBR3PSTFHhww=";
   };
 
-  cargoHash = "sha256-/Sj7TRPsJ2mP8Da2FUhL2+bl5seFFDuS7RqZ1DLTF2o=";
+  cargoHash = "sha256-xkirWIE+RoZVDzkpGk4gf1DHybqCmGO6EzlVnbz+0A8=";
 
   # otel-arrow-rust regenerates its protos from a directory that sits outside the
   # crate, which cargo vendoring drops. Its generated sources are committed, so
