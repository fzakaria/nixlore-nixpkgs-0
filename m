From: =?utf-8?q?Marc_Carr=C3=A9?= <carre.marc@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] databricks-cli: 0.290.2 -> 1.0.0
Date: Sun, 24 May 2026 13:11:53 +0000
Message-ID: <523613.patch.b731d3c84557@nixpkgs.nixlore.dev>
In-Reply-To: <523613@nixpkgs.nixlore.dev>
References: <523613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523613/commits/b731d3c84557d95a797c066bb7d70c987e7d627f
X-GitHub-Login: marccarre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/da/databricks-cli/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/da/databricks-cli/package.nix b/pkgs/by-name/da/databricks-cli/package.nix
index dc930df6dd71..c23c9ccd5988 100644
--- a/pkgs/by-name/da/databricks-cli/package.nix
+++ b/pkgs/by-name/da/databricks-cli/package.nix
@@ -10,13 +10,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "databricks-cli";
-  version = "0.290.2";
+  version = "1.0.0";
 
   src = fetchFromGitHub {
     owner = "databricks";
     repo = "cli";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-kIliLlOd6/1lddWK3VtxoXvP30SajDWB6zVO4gKe9Fo=";
+    hash = "sha256-a55OLPkJKZzjo65+GMVO2ZOLxwasYAsMLcVSEwiw4Uo=";
   };
 
   # Otherwise these tests fail asserting that the version is 0.0.0-dev
@@ -25,7 +25,7 @@ buildGoModule (finalAttrs: {
       --replace-fail "cli/0.0.0-dev" "cli/${finalAttrs.version}"
   '';
 
-  vendorHash = "sha256-8PJ2M5L8DkL4ydtUQbw0wKvt+5rVYbOAAGvURkSMm/o=";
+  vendorHash = "sha256-M8CRwTGZzkfkQfvrT3y4wRlpSQ9y74DbHlG4dazMwM8=";
 
   excludedPackages = [
     "bundle/internal"
