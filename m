From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fmd-server: 0.17.0 -> 0.17.1
Date: Sun, 08 Nov 2026 07:54:37 +0000
Message-ID: <584852.patch.765f7ca825f8@nixpkgs.nixlore.dev>
In-Reply-To: <584852@nixpkgs.nixlore.dev>
References: <584852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584852/commits/765f7ca825f8738a9644db8231265753025d4ebf
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fm/fmd-server/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/fm/fmd-server/package.nix b/pkgs/by-name/fm/fmd-server/package.nix
index 8dca6506a7a1..18a3cabf0d1e 100644
--- a/pkgs/by-name/fm/fmd-server/package.nix
+++ b/pkgs/by-name/fm/fmd-server/package.nix
@@ -17,12 +17,12 @@ buildGoModule (
   in
   {
     pname = "fmd-server";
-    version = "0.17.0";
+    version = "0.17.1";
     src = fetchFromGitLab {
       owner = "fmd-foss";
       repo = "fmd-server";
       tag = "v${finalAttrs.version}";
-      hash = "sha256-drZQj5tp0cHvrc+T1ESBHNNt0VoHhS9O93LIwjw2eCc=";
+      hash = "sha256-3qnb44cSuPI4bB+z/6KPy7zGX4gzcUYmGn9Y2GxFogU=";
     };
 
     pnpmDeps = fetchPnpmDeps {
@@ -30,10 +30,10 @@ buildGoModule (
       pnpm = pnpm_11;
       sourceRoot = "${finalAttrs.src.name}/${ui.pnpmRoot}";
       fetcherVersion = 4;
-      hash = "sha256-L6O1xsRw3ZwWg+83hC5n3a83RzSh9u0289gUHzfubJE=";
+      hash = "sha256-ACpYjIr+KLmspxdg4GZ4+mM8Yg8cyE972EZ64yy4CUA=";
     };
 
-    vendorHash = "sha256-fTteh+h4PqiISrqSjEK59jBog+tOu7Yzql8nYRK7q74=";
+    vendorHash = "sha256-VaNSO6J5ZDhzKpc+OSo0IyYczqIoNlz4fUaCqx2Ne/o=";
 
     preBuild = ''
       cp -r ${ui}/${ui.distRoot} web/
