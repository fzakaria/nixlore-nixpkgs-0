From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kando: 3.0.0 -> 3.0.1
Date: Sun, 25 Oct 2026 06:01:12 +0000
Message-ID: <578638.patch.866a28362292@nixpkgs.nixlore.dev>
In-Reply-To: <578638@nixpkgs.nixlore.dev>
References: <578638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578638/commits/866a283622927bb9f937e4bdd51a8c5b2d9b87d0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ka/kando/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ka/kando/package.nix b/pkgs/by-name/ka/kando/package.nix
index cc57d9f7a3c7..7839a3027532 100644
--- a/pkgs/by-name/ka/kando/package.nix
+++ b/pkgs/by-name/ka/kando/package.nix
@@ -23,20 +23,20 @@
 
 buildNpmPackage (finalAttrs: {
   pname = "kando";
-  version = "3.0.0";
+  version = "3.0.1";
 
   src = fetchFromGitHub {
     owner = "kando-menu";
     repo = "kando";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-UBah/yWcGGyrZpSmahYO4mdYuaP3WQ2PnoZ1gfgWSZk=";
+    hash = "sha256-ZkhN31zXqrVqHGdYfsJxDgzcmDm7+kpXvsh2oZIgwNw=";
   };
 
   patches = [
     ./add-deep-link-note.patch
   ];
 
-  npmDepsHash = "sha256-OUtUYSOjxBi8RPswGUTQKpt86ovW3k+qffcCxW2N9xw=";
+  npmDepsHash = "sha256-u/1239QXrhiOiDHnox7uW1gzJD1BGPgU7LpU2WeDD4w=";
 
   npmFlags = [ "--ignore-scripts" ];
 
