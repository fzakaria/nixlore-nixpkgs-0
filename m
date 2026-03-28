From: "MCB-SMART-BOY" <2720838051@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/15] gridix: 3.3.0 -> 3.3.1
Date: Sat, 28 Mar 2026 00:28:40 +0000
Message-ID: <504260.patch.046a298539df@nixpkgs.nixlore.dev>
In-Reply-To: <504260@nixpkgs.nixlore.dev>
References: <504260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504260/commits/046a298539df7e48e09933123a74db8639394f5f
X-GitHub-Login: MCB-SMART-BOY
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gr/gridix/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gr/gridix/package.nix b/pkgs/by-name/gr/gridix/package.nix
index 068223331ec8..54af018fcc4c 100644
--- a/pkgs/by-name/gr/gridix/package.nix
+++ b/pkgs/by-name/gr/gridix/package.nix
@@ -11,16 +11,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "gridix";
-  version = "3.3.0";
+  version = "3.3.1";
 
   src = fetchFromGitHub {
     owner = "MCB-SMART-BOY";
     repo = "Gridix";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-BkkthOEkwUkVcGZAjACUtcpTm5z1u3JV2yr1q/rdx6c=";
+    hash = "sha256-dep7YtRbXXJGvaP125oIqWrchXb36Yrp1gpBFagDyRI=";
   };
 
-  cargoHash = "sha256-Vijt/DSutqlgBcUBfLfkm5dfYKsjsgwueYqHTqdoDo0=";
+  cargoHash = "sha256-Lynch6eKL8ovoxFsEo6j7bo4zblmz4N5XWPxu6SDT+c=";
 
   nativeBuildInputs = [
     pkg-config
