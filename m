From: "Benedikt Ritter" <beneritter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 62/84] sonar-scanner-cli: update mvnHash after maven package update
Date: Mon, 19 Oct 2026 11:50:30 +0000
Message-ID: <575970.patch.041a857be455@nixpkgs.nixlore.dev>
In-Reply-To: <575970@nixpkgs.nixlore.dev>
References: <575970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575970/commits/041a857be455d5a0ddf8ccfe5152aa8c6dd61600
X-GitHub-Login: britter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/so/sonar-scanner-cli/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/so/sonar-scanner-cli/package.nix b/pkgs/by-name/so/sonar-scanner-cli/package.nix
index a58f0f2e9188..7a97494681b4 100644
--- a/pkgs/by-name/so/sonar-scanner-cli/package.nix
+++ b/pkgs/by-name/so/sonar-scanner-cli/package.nix
@@ -20,7 +20,7 @@ maven.buildMavenPackage rec {
     hash = "sha256-la4I8YBKWXsiIXOUV0IIXBKeeeEEHNXe1RPap/wlZDA=";
   };
 
-  mvnHash = "sha256-iACIxMRXAZMezU0cGRGc5EGr9YTfH3PyyKQgmzHdpsU=";
+  mvnHash = "sha256-wGNpvYm4BV2Tv8yt+ssecS1CQnB7xqwjUrfOchg51Pk=";
 
   mvnParameters = "-Dproject.build.outputTimestamp=1980-01-01T00:00:02Z";
 
