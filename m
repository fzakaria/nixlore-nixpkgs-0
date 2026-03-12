From: "Anthony ROUSSEL" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] swagger-codegen3: 3.0.75 -> 3.0.81
Date: Thu, 12 Mar 2026 21:18:28 +0000
Message-ID: <499376.patch.07a6f498d395@nixpkgs.nixlore.dev>
In-Reply-To: <499376@nixpkgs.nixlore.dev>
References: <499376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499376/commits/07a6f498d3950d7afb624141d4abca35408cd8e3
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/swagger-api/swagger-codegen/compare/v3.0.75...v3.0.81
---
 pkgs/by-name/sw/swagger-codegen3/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sw/swagger-codegen3/package.nix b/pkgs/by-name/sw/swagger-codegen3/package.nix
index 0e79cff2be0d..e14bc9c53904 100644
--- a/pkgs/by-name/sw/swagger-codegen3/package.nix
+++ b/pkgs/by-name/sw/swagger-codegen3/package.nix
@@ -9,16 +9,16 @@
 
 maven.buildMavenPackage rec {
   pname = "swagger-codegen3";
-  version = "3.0.77";
+  version = "3.0.81";
 
   src = fetchFromGitHub {
     owner = "swagger-api";
     repo = "swagger-codegen";
     tag = "v${version}";
-    hash = "sha256-TIgn4xyFUoMk5lkYNCK9vl2Z0a46HsC5lIa2QlIBg0w=";
+    hash = "sha256-5p8wVdPRsepwuXgl8weotxXrdGJcbe0Qv1VceCFrNdM=";
   };
 
-  mvnHash = "sha256-fvzmCLpN3+3D/IZOpJ5ZmraYS+79j9wFiedQmFZ6RIs=";
+  mvnHash = "sha256-d8OVpSRQWbajXnM1eCKOOmUVHPpBR2AVeZMdJXbBbLg=";
 
   mvnParameters = toString [
     "-Dproject.build.outputTimestamp=1980-01-01T00:00:02Z"
