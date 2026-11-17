From: "jon" <jon.garmilla.dev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] arkade: 0.11.116 -> 0.12.1
Date: Tue, 17 Nov 2026 09:36:32 +0000
Message-ID: <589422.patch.9b3078fe88bd@nixpkgs.nixlore.dev>
In-Reply-To: <589422@nixpkgs.nixlore.dev>
References: <589422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589422/commits/9b3078fe88bd5362277c3781dfbb257f3e94449e
X-GitHub-Login: jon-garmilla-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/alexellis/arkade/compare/refs/tags/0.11.116...0.12.1
---
 pkgs/by-name/ar/arkade/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ar/arkade/package.nix b/pkgs/by-name/ar/arkade/package.nix
index 770583bc2c0b..bd244fe4fa17 100644
--- a/pkgs/by-name/ar/arkade/package.nix
+++ b/pkgs/by-name/ar/arkade/package.nix
@@ -8,13 +8,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "arkade";
-  version = "0.11.116";
+  version = "0.12.1";
 
   src = fetchFromGitHub {
     owner = "alexellis";
     repo = "arkade";
     tag = finalAttrs.version;
-    hash = "sha256-59e30fzfO0mUr6gP27i0+KzA/rVy2DCFN6v7xW8pD0E=";
+    hash = "sha256-5iRdvcqdz4q8ojwFh8Uurb0ZrlAgBaaHuqrljYCJpAA=";
   };
 
   env.CGO_ENABLED = 0;
