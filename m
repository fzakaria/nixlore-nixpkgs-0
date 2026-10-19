From: "Benedikt Ritter" <beneritter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 30/84] jugglinglab: update mvnHash after maven package update
Date: Mon, 19 Oct 2026 11:49:58 +0000
Message-ID: <575970.patch.7212fcf5930f@nixpkgs.nixlore.dev>
In-Reply-To: <575970@nixpkgs.nixlore.dev>
References: <575970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575970/commits/7212fcf5930f5896c9e33133817ad44716740656
X-GitHub-Login: britter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ju/jugglinglab/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ju/jugglinglab/package.nix b/pkgs/by-name/ju/jugglinglab/package.nix
index 1841aefd1dcb..aafa0d9dd1dc 100644
--- a/pkgs/by-name/ju/jugglinglab/package.nix
+++ b/pkgs/by-name/ju/jugglinglab/package.nix
@@ -40,7 +40,7 @@ maven.buildMavenPackage rec {
       --replace-fail "/opt/juggling-lab/lib/Juggling_Lab.png" "jugglinglab"
   '';
 
-  mvnHash = "sha256-1Uzo9nRw+YR/sd7CC9MTPe/lttkRX6BtmcsHaagP1Do=";
+  mvnHash = "sha256-2F9FMCLHhBOvF4V3EYk0F1eFEPFgtQ/tgViqJ54DRgI=";
 
   # fix jar timestamps for reproducibility
   mvnParameters = "-Dproject.build.outputTimestamp=1980-01-01T00:00:02Z";
