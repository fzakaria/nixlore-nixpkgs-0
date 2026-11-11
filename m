From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] clickhouse-backup: 2.8.0 -> 2.8.3
Date: Wed, 11 Nov 2026 23:55:46 +0000
Message-ID: <586973.patch.e142289910e0@nixpkgs.nixlore.dev>
In-Reply-To: <586973@nixpkgs.nixlore.dev>
References: <586973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586973/commits/e142289910e054b66be23d91589f9be4b75f5cb5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/clickhouse-backup/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/cl/clickhouse-backup/package.nix b/pkgs/by-name/cl/clickhouse-backup/package.nix
index 1c4d3c9d5448..36328f0fb4d9 100644
--- a/pkgs/by-name/cl/clickhouse-backup/package.nix
+++ b/pkgs/by-name/cl/clickhouse-backup/package.nix
@@ -9,16 +9,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "clickhouse-backup";
-  version = "2.8.0";
+  version = "2.8.3";
 
   src = fetchFromGitHub {
     owner = "Altinity";
     repo = "clickhouse-backup";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-FULdduxFQe1T2UbD/ieE7+ZqRqnRDvbydbmcC2v+D1I=";
+    hash = "sha256-gnC9RdH3a7TShaATZQrpiVjDOgTCVsVZ0K9SVTTMTnA=";
   };
 
-  vendorHash = "sha256-fCn3zEaAR+HnbYKNhtuapvThMcIMgcMGCfpEDTZ+jcM=";
+  vendorHash = "sha256-DXmCD6YgwaHfSeTlW/ZOzMa2axNGKJ2yD1vzl//fNB0=";
 
   ldflags = [
     "-X main.version=${finalAttrs.version}"
