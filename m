From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hot-resize: 0.1.7 -> 0.1.8
Date: Fri, 16 Oct 2026 13:27:50 +0000
Message-ID: <574843.patch.1e74e402e16f@nixpkgs.nixlore.dev>
In-Reply-To: <574843@nixpkgs.nixlore.dev>
References: <574843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574843/commits/1e74e402e16fee790c7325a0eb88769d306cbf51
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ho/hot-resize/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ho/hot-resize/package.nix b/pkgs/by-name/ho/hot-resize/package.nix
index 6c82cd57bc4f..1c928fd386a8 100644
--- a/pkgs/by-name/ho/hot-resize/package.nix
+++ b/pkgs/by-name/ho/hot-resize/package.nix
@@ -15,16 +15,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "hot-resize";
-  version = "0.1.7";
+  version = "0.1.8";
 
   src = fetchFromGitHub {
     owner = "liberodark";
     repo = "hot-resize";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-TMLtU2c5jkZEc14rII/+I1GtUzBnnZgPyPUgghqs7sM=";
+    hash = "sha256-CZZKxWg6EPx7kyFCExHUWXM0Be0kjdcD0bjyPTBtfvE=";
   };
 
-  cargoHash = "sha256-z9jWAGhSjYFQ8EhK0V4JsxToLYbEB4TJvhJJfUTGZS0=";
+  cargoHash = "sha256-TAvYQFSHDRNqBhEiGyAxbBTOeJ4GgQwCD2L+O5QYgRg=";
 
   nativeBuildInputs = [
     makeWrapper
