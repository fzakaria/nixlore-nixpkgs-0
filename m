From: "Benedikt Ritter" <beneritter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 71/84] sportstracker: update mvnHash after maven package update
Date: Mon, 19 Oct 2026 11:50:39 +0000
Message-ID: <575970.patch.029da96d905f@nixpkgs.nixlore.dev>
In-Reply-To: <575970@nixpkgs.nixlore.dev>
References: <575970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575970/commits/029da96d905f07b44a9a5cb73b891d34fe46e282
X-GitHub-Login: britter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sp/sportstracker/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/sp/sportstracker/package.nix b/pkgs/by-name/sp/sportstracker/package.nix
index 4c8a60fc4fce..b5c5f4a24d84 100644
--- a/pkgs/by-name/sp/sportstracker/package.nix
+++ b/pkgs/by-name/sp/sportstracker/package.nix
@@ -39,7 +39,7 @@ maven.buildMavenPackage rec {
   ];
 
   mvnJdk = jdkWithJFX;
-  mvnHash = "sha256-dAANjxM9cEEw+y3tOLHykxjdlVQh8I7pd/9k3lbkgzY=";
+  mvnHash = "sha256-Lm97XKv/AQuz9NSysgGJ5TpuLiFbx41oVdSgFy/YsgQ=";
 
   mvnParameters = toString [
     "-Dproject.build.outputTimestamp=1980-01-01T00:00:02Z" # set fixed build timestamp for deterministic jar
