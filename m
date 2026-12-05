From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gpu-viewer: 4.05 -> 4.10
Date: Sat, 05 Dec 2026 15:38:31 +0000
Message-ID: <597977.patch.ce834014801d@nixpkgs.nixlore.dev>
In-Reply-To: <597977@nixpkgs.nixlore.dev>
References: <597977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597977/commits/ce834014801d92e57b9b34ca99e0666ca2e8dfb9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gp/gpu-viewer/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gp/gpu-viewer/package.nix b/pkgs/by-name/gp/gpu-viewer/package.nix
index cb9ee14c3708..499516d2fcad 100644
--- a/pkgs/by-name/gp/gpu-viewer/package.nix
+++ b/pkgs/by-name/gp/gpu-viewer/package.nix
@@ -29,14 +29,14 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "gpu-viewer";
-  version = "4.05";
+  version = "4.10";
   pyproject = false;
 
   src = fetchFromGitHub {
     owner = "arunsivaramanneo";
     repo = "gpu-viewer";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-B+tjIDpoItGKTm0R1Yj+hKYZCxncdQP7p6ijOA2EAgM=";
+    hash = "sha256-hzpJ0nmxqhI1bt5fB21eaeU8rEGCCzBnqUajjhOTCJk=";
   };
 
   nativeBuildInputs = [
