From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] markdownlint-cli: 0.49.1 -> 0.50.0
Date: Sun, 25 Oct 2026 03:43:05 +0000
Message-ID: <578616.patch.95cf8b19fd99@nixpkgs.nixlore.dev>
In-Reply-To: <578616@nixpkgs.nixlore.dev>
References: <578616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578616/commits/95cf8b19fd99e3a5157e6647fdd5fc7022d97c6a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/markdownlint-cli/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ma/markdownlint-cli/package.nix b/pkgs/by-name/ma/markdownlint-cli/package.nix
index edaa8a8c37e8..e8cf30b4909c 100644
--- a/pkgs/by-name/ma/markdownlint-cli/package.nix
+++ b/pkgs/by-name/ma/markdownlint-cli/package.nix
@@ -6,16 +6,16 @@
 
 buildNpmPackage rec {
   pname = "markdownlint-cli";
-  version = "0.49.1";
+  version = "0.50.0";
 
   src = fetchFromGitHub {
     owner = "igorshubovych";
     repo = "markdownlint-cli";
     rev = "v${version}";
-    hash = "sha256-+zR/A7cp85ggX8MwidRzIPQ54Su4SyGOQtWy9c6fdk8=";
+    hash = "sha256-Qg7oB27efO3VOm0RQ8xahkR/5ryD4VKUTOk9IibTeBI=";
   };
 
-  npmDepsHash = "sha256-UMaE1ZAha8D8v387YlVn47AEu6YwNop1yh80gd1Gwh4=";
+  npmDepsHash = "sha256-gZjvgpYWymj85ejXKMN9iKNk1sHxOXwe1PpbzUwfobI=";
 
   dontNpmBuild = true;
 
