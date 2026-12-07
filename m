From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fishPlugins.spark: 1.2.0 -> 2.0.0
Date: Mon, 07 Dec 2026 15:02:32 +0000
Message-ID: <598793.patch.5c8314fb4f1f@nixpkgs.nixlore.dev>
In-Reply-To: <598793@nixpkgs.nixlore.dev>
References: <598793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598793/commits/5c8314fb4f1fdb63b835546ecaab371aa0602133
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/shells/fish/plugins/spark.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/shells/fish/plugins/spark.nix b/pkgs/shells/fish/plugins/spark.nix
index 818536596f3f..2ab57f756ab8 100644
--- a/pkgs/shells/fish/plugins/spark.nix
+++ b/pkgs/shells/fish/plugins/spark.nix
@@ -6,13 +6,13 @@
 let
   self = buildFishPlugin {
     pname = "spark";
-    version = "1.2.0";
+    version = "2.0.0";
 
     src = fetchFromGitHub {
       owner = "jorgebucaran";
       repo = "spark.fish";
       tag = self.version;
-      hash = "sha256-AIFj7lz+QnqXGMBCfLucVwoBR3dcT0sLNPrQxA5qTuU=";
+      hash = "sha256-cdrpXWgMn3ZuDsBxdbJPQIjUtA6i8DK3nziqHW484gA=";
     };
 
     meta = {
