From: "Hythera" <87016780+Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] filius: 2.9.4 -> 2.10.1
Date: Sun, 03 May 2026 20:59:18 +0000
Message-ID: <516231.patch.34e94c30c3a4@nixpkgs.nixlore.dev>
In-Reply-To: <516231@nixpkgs.nixlore.dev>
References: <516231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516231/commits/34e94c30c3a447fb90a22b30f8eff049ca50d774
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

changelog: https://gitlab.com/filius1/filius/-/blob/master/Changelog.md

diff: 'https://gitlab.com/filius1/filius/-/compare/2.9.4...v2.10.1
---
 pkgs/by-name/fi/filius/package.nix | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/fi/filius/package.nix b/pkgs/by-name/fi/filius/package.nix
index b3fe6f99b635..4857cf44688f 100644
--- a/pkgs/by-name/fi/filius/package.nix
+++ b/pkgs/by-name/fi/filius/package.nix
@@ -10,17 +10,16 @@
 
 maven.buildMavenPackage rec {
   pname = "filius";
-  version = "2.9.4";
+  version = "2.10.1";
 
   src = fetchFromGitLab {
     owner = "filius1";
     repo = "filius";
-    # they seem to have stopped using the "v" prefix since 2.9.3
-    tag = version;
-    hash = "sha256-nQyDPLDQe5kFH3PhCmLqAt8kVnitPwX5K3xLnyntF5k=";
+    tag = "v${version}";
+    hash = "sha256-q6A+S50n09DgwayylAWbUFQ/sqfCVEkIoWCRtZT80M8=";
   };
 
-  mvnHash = "sha256-6Qq/7vgA9bWQK+k66qORNwvLKMR1U5yb95DJMWaDq/k=";
+  mvnHash = "sha256-R14EtImJJEC/DhKm7MKWzq9XEOqDGNPtLIaK3OKbyiQ=";
   mvnParameters = "-Plinux";
 
   # tests want to create an X11 window which isn't often feasible
