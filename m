From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] flux-build: 3.0.10 -> 3.1.3
Date: Sat, 25 Jul 2026 20:41:48 +0000
Message-ID: <545747.patch.9eeb06ccc90f@nixpkgs.nixlore.dev>
In-Reply-To: <545747@nixpkgs.nixlore.dev>
References: <545747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545747/commits/9eeb06ccc90fa4684c27a9cd95e2eb0ca49f67e8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fl/flux-build/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fl/flux-build/package.nix b/pkgs/by-name/fl/flux-build/package.nix
index ec9940a227e2..036b71f524f7 100644
--- a/pkgs/by-name/fl/flux-build/package.nix
+++ b/pkgs/by-name/fl/flux-build/package.nix
@@ -7,7 +7,7 @@
 
 buildGoModule (finalAttrs: {
   pname = "flux-build";
-  version = "3.0.10";
+  version = "3.1.3";
 
   __structuredAttrs = true;
 
@@ -15,10 +15,10 @@ buildGoModule (finalAttrs: {
     owner = "DoodleScheduling";
     repo = "flux-build";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ToQVm69XqJgRahunUXjNnIiieqSV8TzgFdtFJktz5/g=";
+    hash = "sha256-v5QjMgy9v0NAhGiqrYAHsxF1fWD5j9O0f1LUpIhe/is=";
   };
 
-  vendorHash = "sha256-kVi/VVVPTblDvCjvnsKxfqYELBahHmzTlW74ktdZC7k=";
+  vendorHash = "sha256-NNJYAqkwW/tpiG5tuu6Q4gwGQ7KF7pSXCSXsW/xd4QM=";
 
   passthru.updateScript = nix-update-script { };
 
