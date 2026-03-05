From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] protoc-gen-go-ttrpc: 1.2.7 -> 1.2.8
Date: Thu, 05 Mar 2026 02:12:12 +0000
Message-ID: <496755.patch.faad8694de33@nixpkgs.nixlore.dev>
In-Reply-To: <496755@nixpkgs.nixlore.dev>
References: <496755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496755/commits/faad8694de332ba0e747287b9868bae9a1a0a600
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/protoc-gen-go-ttrpc/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pr/protoc-gen-go-ttrpc/package.nix b/pkgs/by-name/pr/protoc-gen-go-ttrpc/package.nix
index 265a85b4ee82..94e73cc450ba 100644
--- a/pkgs/by-name/pr/protoc-gen-go-ttrpc/package.nix
+++ b/pkgs/by-name/pr/protoc-gen-go-ttrpc/package.nix
@@ -6,17 +6,17 @@
 
 buildGoModule (finalAttrs: {
   pname = "protoc-gen-go-ttrpc";
-  version = "1.2.7";
+  version = "1.2.8";
 
   src = fetchFromGitHub {
     owner = "containerd";
     repo = "ttrpc";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-oQamR59cQrcuw9tervKrf+2vYnweRRNgST8GObFNjTk=";
+    hash = "sha256-B7tEuRHBMzZZ7NZ3zliFpXqtZcApDEYz6T4ZHzd4bD0=";
   };
 
   proxyVendor = true;
-  vendorHash = "sha256-ecEO3ZM4RWl6fXvCkncetjgUZB4+LBzSFVTgiYO3tOU=";
+  vendorHash = "sha256-fDq1lYp1JB5CQUOQcM1KCO0W1d37u3x22MSJCzUCYdE=";
 
   subPackages = [
     "cmd/protoc-gen-go-ttrpc"
