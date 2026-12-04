From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openhue-cli: 0.26 -> 0.27
Date: Fri, 04 Dec 2026 19:47:20 +0000
Message-ID: <597625.patch.1a7aaf92a6af@nixpkgs.nixlore.dev>
In-Reply-To: <597625@nixpkgs.nixlore.dev>
References: <597625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597625/commits/1a7aaf92a6af1e82d2c4658e484cf49efea6aef9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openhue-cli/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/op/openhue-cli/package.nix b/pkgs/by-name/op/openhue-cli/package.nix
index 33ba8bed475e..79925538b606 100644
--- a/pkgs/by-name/op/openhue-cli/package.nix
+++ b/pkgs/by-name/op/openhue-cli/package.nix
@@ -8,13 +8,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "openhue-cli";
-  version = "0.26";
+  version = "0.27";
 
   src = fetchFromGitHub {
     owner = "openhue";
     repo = "openhue-cli";
     tag = finalAttrs.version;
-    hash = "sha256-oMcxN4qfrmQZYs75Hrd/Lr4TuXGLQq+XlY8gmUezkQg=";
+    hash = "sha256-/2xfkIZOTd+qN5bVan4mxpOSs1shaUjCXMFz2PSzt+I=";
     leaveDotGit = true;
     postFetch = ''
       cd "$out"
@@ -23,7 +23,7 @@ buildGoModule (finalAttrs: {
     '';
   };
 
-  vendorHash = "sha256-Ha55ZFEmUSgyb3EPQV0hHKRdYdr3JUA8gKicSYlmVYo=";
+  vendorHash = "sha256-ZpEqlWlv7jjiLIJna0p/pXFd3wjGrK0xKzDv55cPXYI=";
 
   env.CGO_ENABLED = 0;
 
