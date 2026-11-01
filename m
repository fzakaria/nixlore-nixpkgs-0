From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lazyworktree: 1.50.1 -> 1.52.0
Date: Sun, 01 Nov 2026 15:51:00 +0000
Message-ID: <581811.patch.fc6dc0eda440@nixpkgs.nixlore.dev>
In-Reply-To: <581811@nixpkgs.nixlore.dev>
References: <581811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581811/commits/fc6dc0eda4408ab90b28ccf5e30479073253b342
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/la/lazyworktree/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/la/lazyworktree/package.nix b/pkgs/by-name/la/lazyworktree/package.nix
index 3374725ea89f..8ab59f4244e1 100644
--- a/pkgs/by-name/la/lazyworktree/package.nix
+++ b/pkgs/by-name/la/lazyworktree/package.nix
@@ -10,16 +10,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "lazyworktree";
-  version = "1.50.1";
+  version = "1.52.0";
 
   src = fetchFromGitHub {
     owner = "chmouel";
     repo = "lazyworktree";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-JLATYk1lGmMljMdfHnL6HOByRpxsMtj/SiUN4y2mQJg=";
+    hash = "sha256-JQaZgWSEiSFKl8UUSErBnyXezCk1rS4aB9ohtYDJVYs=";
   };
 
-  vendorHash = "sha256-Y46/ewBZqxLgxsFtAt2lh+jIwwLnNiso7tY4tj5nqec=";
+  vendorHash = "sha256-9VP6ZIzEm62Rpzt11X01Ni48aANo4NAHF4TCCpGyWN0=";
 
   nativeBuildInputs = [ installShellFiles ];
 
