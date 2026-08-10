From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode-extensions.oracle.oracle-java: 26.0.0 -> 26.0.2
Date: Mon, 10 Aug 2026 04:42:22 +0000
Message-ID: <551005.patch.0cdb728d5d64@nixpkgs.nixlore.dev>
In-Reply-To: <551005@nixpkgs.nixlore.dev>
References: <551005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551005/commits/0cdb728d5d6467e0c0396afbd31d7fd1d4758e01
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/vscode/extensions/oracle.oracle-java/default.nix  | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/vscode/extensions/oracle.oracle-java/default.nix b/pkgs/applications/editors/vscode/extensions/oracle.oracle-java/default.nix
index 2c7b61128616..0241c47527b3 100644
--- a/pkgs/applications/editors/vscode/extensions/oracle.oracle-java/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/oracle.oracle-java/default.nix
@@ -7,8 +7,8 @@ vscode-utils.buildVscodeMarketplaceExtension rec {
   mktplcRef = {
     name = "oracle-java";
     publisher = "oracle";
-    version = "26.0.0";
-    hash = "sha256-SfZMOiSuABXcYVi4CmxUUUIeAUmp6s45jjyy4HXoe24=";
+    version = "26.0.2";
+    hash = "sha256-H7zHHGEHFrxitarQ32AqlRSdKIaHFxcIUMzjtY6WSHk=";
   };
 
   meta = {
