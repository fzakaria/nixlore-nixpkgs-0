From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] markdownlint-cli: 0.50.0 -> 0.50.1
Date: Sun, 22 Nov 2026 02:19:12 +0000
Message-ID: <591561.patch.c8c0395832e6@nixpkgs.nixlore.dev>
In-Reply-To: <591561@nixpkgs.nixlore.dev>
References: <591561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591561/commits/c8c0395832e69adb0c293b5d413a26abe8760755
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/markdownlint-cli/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ma/markdownlint-cli/package.nix b/pkgs/by-name/ma/markdownlint-cli/package.nix
index e8cf30b4909c..48de11eb0f90 100644
--- a/pkgs/by-name/ma/markdownlint-cli/package.nix
+++ b/pkgs/by-name/ma/markdownlint-cli/package.nix
@@ -6,16 +6,16 @@
 
 buildNpmPackage rec {
   pname = "markdownlint-cli";
-  version = "0.50.0";
+  version = "0.50.1";
 
   src = fetchFromGitHub {
     owner = "igorshubovych";
     repo = "markdownlint-cli";
     rev = "v${version}";
-    hash = "sha256-Qg7oB27efO3VOm0RQ8xahkR/5ryD4VKUTOk9IibTeBI=";
+    hash = "sha256-wYPolGwGOSoEfyIfem2QZMfIWRc4COJU2RgWS+eGXHo=";
   };
 
-  npmDepsHash = "sha256-gZjvgpYWymj85ejXKMN9iKNk1sHxOXwe1PpbzUwfobI=";
+  npmDepsHash = "sha256-eCF+C/btlyh1kMS7W4h88tLfrv3X2nX1Lpljf3WT+UE=";
 
   dontNpmBuild = true;
 
