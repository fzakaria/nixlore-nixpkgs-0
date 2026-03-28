From: "MCB-SMART-BOY" <2720838051@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/15] gridix: update to 3.6.0
Date: Sat, 28 Mar 2026 00:28:42 +0000
Message-ID: <504260.patch.0c52520bc2c0@nixpkgs.nixlore.dev>
In-Reply-To: <504260@nixpkgs.nixlore.dev>
References: <504260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504260/commits/0c52520bc2c031540745a98b0d7ce97fc7307cba
X-GitHub-Login: MCB-SMART-BOY
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gr/gridix/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gr/gridix/package.nix b/pkgs/by-name/gr/gridix/package.nix
index ec009791523f..343767d2f955 100644
--- a/pkgs/by-name/gr/gridix/package.nix
+++ b/pkgs/by-name/gr/gridix/package.nix
@@ -11,16 +11,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "gridix";
-  version = "3.4.0";
+  version = "3.6.0";
 
   src = fetchFromGitHub {
     owner = "MCB-SMART-BOY";
     repo = "Gridix";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-0GBjXjTxHOtGNDHzDv5LTQ8BwisIw69XEoBltxpmBxM=";
+    hash = "sha256-iz28bP/ZqrDbtNbCjfDpB/SU/KTeaoN63rtELs7QOlI=";
   };
 
-  cargoHash = "sha256-ruV8SJxNkb03fYfyVqvSsr5J8tyfZCwTefOZ7mi41q0=";
+  cargoHash = "sha256-rfbk9U9rXCqpW7L+uQnHM3i7VyAKAjbmMvhE+twE6zI=";
 
   nativeBuildInputs = [
     pkg-config
