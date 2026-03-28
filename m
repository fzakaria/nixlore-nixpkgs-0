From: "MCB-SMART-BOY" <2720838051@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/15] gridix: init at 3.4.0
Date: Sat, 28 Mar 2026 00:28:41 +0000
Message-ID: <504260.patch.fe80adcb0911@nixpkgs.nixlore.dev>
In-Reply-To: <504260@nixpkgs.nixlore.dev>
References: <504260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504260/commits/fe80adcb0911e98272b9eef796db82b87874457f
X-GitHub-Login: MCB-SMART-BOY
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gr/gridix/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gr/gridix/package.nix b/pkgs/by-name/gr/gridix/package.nix
index 54af018fcc4c..ec009791523f 100644
--- a/pkgs/by-name/gr/gridix/package.nix
+++ b/pkgs/by-name/gr/gridix/package.nix
@@ -11,16 +11,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "gridix";
-  version = "3.3.1";
+  version = "3.4.0";
 
   src = fetchFromGitHub {
     owner = "MCB-SMART-BOY";
     repo = "Gridix";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-dep7YtRbXXJGvaP125oIqWrchXb36Yrp1gpBFagDyRI=";
+    hash = "sha256-0GBjXjTxHOtGNDHzDv5LTQ8BwisIw69XEoBltxpmBxM=";
   };
 
-  cargoHash = "sha256-Lynch6eKL8ovoxFsEo6j7bo4zblmz4N5XWPxu6SDT+c=";
+  cargoHash = "sha256-ruV8SJxNkb03fYfyVqvSsr5J8tyfZCwTefOZ7mi41q0=";
 
   nativeBuildInputs = [
     pkg-config
