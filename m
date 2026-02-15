From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linuxPackages.rust-out-of-tree-module: 0-unstable-2025-03-10 -> 0-unstable-2025-11-12
Date: Sun, 15 Feb 2026 10:43:31 +0000
Message-ID: <490625.patch.33769a20e460@nixpkgs.nixlore.dev>
In-Reply-To: <490625@nixpkgs.nixlore.dev>
References: <490625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490625/commits/33769a20e460a38866e2fb772c706bdcd2580d3f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/rust-out-of-tree-module/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/os-specific/linux/rust-out-of-tree-module/default.nix b/pkgs/os-specific/linux/rust-out-of-tree-module/default.nix
index 72e9a4f75f67..7b9f00fd6215 100644
--- a/pkgs/os-specific/linux/rust-out-of-tree-module/default.nix
+++ b/pkgs/os-specific/linux/rust-out-of-tree-module/default.nix
@@ -7,14 +7,14 @@
 }:
 kernel.stdenv.mkDerivation {
   pname = "rust-out-of-tree-module";
-  version = "0-unstable-2025-03-10";
+  version = "0-unstable-2025-11-12";
 
   src = fetchFromGitHub {
     owner = "Rust-for-linux";
     repo = "rust-out-of-tree-module";
 
-    rev = "df508ea156314fe281cdaded07bcf89d22c3373a";
-    hash = "sha256-pPK+bvtYOKQDllsK2IzhgaNZzdawbIoK20rLU/olHow=";
+    rev = "00b5a8ee2bf53532d115004d7636b61a54f49802";
+    hash = "sha256-CZw4OZZVHMnN6eHHwLqbEJKhFd0iNa5bgyYArzLPHuI=";
   };
 
   nativeBuildInputs = kernel.moduleBuildDependencies;
