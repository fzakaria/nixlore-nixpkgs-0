From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fastly: 17.2.0 -> 17.3.0
Date: Fri, 04 Dec 2026 05:27:50 +0000
Message-ID: <597350.patch.43f182bb7652@nixpkgs.nixlore.dev>
In-Reply-To: <597350@nixpkgs.nixlore.dev>
References: <597350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597350/commits/43f182bb7652da5be19cc9cc6aa23c8a52306843
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fa/fastly/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fa/fastly/package.nix b/pkgs/by-name/fa/fastly/package.nix
index 2ed954389e11..35f2b1fb6fdf 100644
--- a/pkgs/by-name/fa/fastly/package.nix
+++ b/pkgs/by-name/fa/fastly/package.nix
@@ -11,13 +11,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "fastly";
-  version = "17.2.0";
+  version = "17.3.0";
 
   src = fetchFromGitHub {
     owner = "fastly";
     repo = "cli";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-fw4O1GhU+5ESNO9kEwWdZMV+Ho+g/NlKmKKliocyPxA=";
+    hash = "sha256-hJPFqIBvU6TYXFMi9nPhg7xQnBLM1enQ99R/zeFU1HA=";
     leaveDotGit = true;
     postFetch = ''
       cd "$out"
@@ -28,7 +28,7 @@ buildGoModule (finalAttrs: {
 
   subPackages = [ "cmd/fastly" ];
 
-  vendorHash = "sha256-0pY87lieJWDeeb4wo1lpU+1P+cH/wUMEh0QNVB+FpRw=";
+  vendorHash = "sha256-lP9ErGeT+d6T1mS1SpoiMyc/0wbEKBR/Ei55IIK4S68=";
 
   nativeBuildInputs = [
     installShellFiles
