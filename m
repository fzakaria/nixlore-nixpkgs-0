From: "phuclee" <125681538+phucisstupid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] mise: 2026.10.11 -> 2026.10.14
Date: Thu, 15 Oct 2026 13:19:18 +0000
Message-ID: <574454.patch.197d491e581e@nixpkgs.nixlore.dev>
In-Reply-To: <574454@nixpkgs.nixlore.dev>
References: <574454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574454/commits/197d491e581e284acd33a1fbd02952eae9f2f7a7
X-GitHub-Login: phucisstupid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mi/mise/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mi/mise/package.nix b/pkgs/by-name/mi/mise/package.nix
index fdb15eebb96c..29fad05ba8cc 100644
--- a/pkgs/by-name/mi/mise/package.nix
+++ b/pkgs/by-name/mi/mise/package.nix
@@ -23,16 +23,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "mise";
-  version = "2026.10.11";
+  version = "2026.10.14";
 
   src = fetchFromGitHub {
     owner = "jdx";
     repo = "mise";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-J43v+sQJAbbleZ1YYSKGSQdW1HxuWXN894CeqGZQce0=";
+    hash = "sha256-u3fJYskOFehBntjfTy/tWP7OjAa84GlB0mFjWMjib+Y=";
   };
 
-  cargoHash = "sha256-mYECkQFXDSOX1xz1yvXY+5zZWJ5xLO7MBXCwHWwS24E=";
+  cargoHash = "sha256-4bwGtiNNYPs4PtvFcjumlOK2PpasCkMYnj1yoDX0dP0=";
 
   nativeBuildInputs = [
     installShellFiles
