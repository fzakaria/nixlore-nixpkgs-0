From: "Markus Kowalewski" <markus.kowalewski@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/10] zenoh-plugin-dds: 1.10.1 -> 1.10.2
Date: Wed, 28 Oct 2026 23:14:32 +0000
Message-ID: <580286.patch.ca0615dac563@nixpkgs.nixlore.dev>
In-Reply-To: <580286@nixpkgs.nixlore.dev>
References: <580286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580286/commits/ca0615dac563bbad3208ea076642d1e3afb756f3
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ze/zenoh-plugin-dds/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ze/zenoh-plugin-dds/package.nix b/pkgs/by-name/ze/zenoh-plugin-dds/package.nix
index fc3058fe8997..8fc707c9f4d5 100644
--- a/pkgs/by-name/ze/zenoh-plugin-dds/package.nix
+++ b/pkgs/by-name/ze/zenoh-plugin-dds/package.nix
@@ -6,16 +6,16 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "zenoh-plugin-dds";
-  version = "1.10.1"; # nixpkgs-update: no auto update
+  version = "1.10.2"; # nixpkgs-update: no auto update
 
   src = fetchFromGitHub {
     owner = "eclipse-zenoh";
     repo = "zenoh-plugin-dds";
     tag = finalAttrs.version;
-    hash = "sha256-2o34hiVOBr6GHrhzoWRucs+Kkt4gYqrh6XJ3fBz+hFM=";
+    hash = "sha256-awylJ8kxxkj3famRxEF4kz27YuShSPR4jvpKGgwX3KI=";
   };
 
-  cargoHash = "sha256-dtCcXH5pl+JCN/6c2wb2608WhZJmYSTEHetWPp4WGcQ=";
+  cargoHash = "sha256-25K8HEy8dtvyaGMZomt9mk4ygGcJbJoXKem74a5LMlk=";
 
   nativeBuildInputs = [
     cmake
