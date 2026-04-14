From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] valdi: 1.0.8 -> 1.0.11
Date: Tue, 14 Apr 2026 03:58:33 +0000
Message-ID: <509809.patch.6e58b21d31d3@nixpkgs.nixlore.dev>
In-Reply-To: <509809@nixpkgs.nixlore.dev>
References: <509809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509809/commits/6e58b21d31d30b6cad199f5a36b0b9127a21a2e3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/va/valdi/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/va/valdi/package.nix b/pkgs/by-name/va/valdi/package.nix
index fb79afa06c9c..40364ef56f81 100644
--- a/pkgs/by-name/va/valdi/package.nix
+++ b/pkgs/by-name/va/valdi/package.nix
@@ -6,20 +6,20 @@
 
 buildNpmPackage rec {
   pname = "valdi";
-  version = "1.0.8";
+  version = "1.0.11";
 
   src = fetchFromGitHub {
     owner = "Snapchat";
     repo = "Valdi";
-    rev = "e5bec35276f9aa5727384252fdeefff98dd53d6c";
-    hash = "sha256-cXLSZK7duxdgkAnDDJRDgEVdiz6dt08A7KvrmBfX37c=";
+    rev = "e4f8ab9fa885ac044121ae61186164e36824f18a";
+    hash = "sha256-VWcV7Jg4B50gtMm/6vDZqIo7PG8rqVSA4e9fn3Jw5eI=";
   };
 
   passthru.updateScript = ./update.sh;
 
   sourceRoot = "${src.name}/npm_modules/cli";
 
-  npmDepsHash = "sha256-h1DuH8HE5T7mEBQKlegbqkvRQSx3yEFJhcNVHh5Uo6Y=";
+  npmDepsHash = "sha256-UFdWHEdi6VQYLBQ7gmwxcLNRfoHLKwx4l0ANe5lZnZc=";
 
   meta = {
     description = "Cross-platform UI framework CLI by Snapchat";
