From: "Markus Kowalewski" <markus.kowalewski@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/10] zenoh-backend-influxdb: 1.10.1 -> 1.10.2
Date: Wed, 28 Oct 2026 23:14:30 +0000
Message-ID: <580286.patch.65986a767275@nixpkgs.nixlore.dev>
In-Reply-To: <580286@nixpkgs.nixlore.dev>
References: <580286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580286/commits/65986a7672756087beba88cbf97959769d18d2a7
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ze/zenoh-backend-influxdb/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ze/zenoh-backend-influxdb/package.nix b/pkgs/by-name/ze/zenoh-backend-influxdb/package.nix
index 7c83d33fb82f..7331e02ed62f 100644
--- a/pkgs/by-name/ze/zenoh-backend-influxdb/package.nix
+++ b/pkgs/by-name/ze/zenoh-backend-influxdb/package.nix
@@ -6,16 +6,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "zenoh-backend-influxdb";
-  version = "1.10.1"; # nixpkgs-update: no auto update
+  version = "1.10.2"; # nixpkgs-update: no auto update
 
   src = fetchFromGitHub {
     owner = "eclipse-zenoh";
     repo = "zenoh-backend-influxdb";
     tag = finalAttrs.version;
-    hash = "sha256-HK3qLY/z+IDxuQnGMWauSbQxHYyYlvOlcqFL21igg4Q=";
+    hash = "sha256-wzkFk9wmrOV8oeQ7K9QtS6tSnM2H9Yk68hSXjYHMJGQ=";
   };
 
-  cargoHash = "sha256-lelUOxzw2ILIXgFckXEfpQV8+bZmeICadUiIIHe+DHk=";
+  cargoHash = "sha256-bpP7QD54nGaT9sDTvUXX0gDkwJxGA6pW9kO6YhyKGcQ=";
 
   meta = {
     description = "Backend and Storages for zenoh using InfluxDB";
