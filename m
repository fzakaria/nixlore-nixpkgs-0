From: "jon" <jon.garmilla.dev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] chezmoi: 2.74.2 -> 2.75.0
Date: Wed, 09 Dec 2026 08:38:43 +0000
Message-ID: <599742.patch.cfae96032610@nixpkgs.nixlore.dev>
In-Reply-To: <599742@nixpkgs.nixlore.dev>
References: <599742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599742/commits/cfae960326102d7c7338fa10562ac8a0e4fb7b08
X-GitHub-Login: jon-garmilla-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/twpayne/chezmoi/compare/v2.74.2...v2.75.0

Changelog: https://github.com/twpayne/chezmoi/releases/tag/v2.75.0
---
 pkgs/by-name/ch/chezmoi/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ch/chezmoi/package.nix b/pkgs/by-name/ch/chezmoi/package.nix
index 775722853ef7..c9d47ce8b809 100644
--- a/pkgs/by-name/ch/chezmoi/package.nix
+++ b/pkgs/by-name/ch/chezmoi/package.nix
@@ -8,16 +8,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "chezmoi";
-  version = "2.74.2";
+  version = "2.75.0";
 
   src = fetchFromGitHub {
     owner = "twpayne";
     repo = "chezmoi";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-sS3qPxgJHSZbp1W0LiNWOOdQNX+jK8A0R8QfSobKBsk=";
+    hash = "sha256-W8CDei+y6pMmRzEai1jjF5W7gRA/b87jO4uErjshx/0=";
   };
 
-  vendorHash = "sha256-qwY+jn3rsVmLz7kgOZiSxKsTvNLjglsCW04Vpvgta14=";
+  vendorHash = "sha256-DiJtdmlmh+7hVtvagpSSGUOeE28lNxIg1yMGeIWcc5A=";
 
   nativeBuildInputs = [
     installShellFiles
