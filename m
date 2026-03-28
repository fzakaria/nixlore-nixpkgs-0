From: "MCB-SMART-BOY" <2720838051@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/15] gridix: 3.2.1 -> 3.3.0
Date: Sat, 28 Mar 2026 00:28:39 +0000
Message-ID: <504260.patch.3c7d9646b295@nixpkgs.nixlore.dev>
In-Reply-To: <504260@nixpkgs.nixlore.dev>
References: <504260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504260/commits/3c7d9646b295b90fa55799f8698b4027bed8f4ea
X-GitHub-Login: MCB-SMART-BOY
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gr/gridix/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gr/gridix/package.nix b/pkgs/by-name/gr/gridix/package.nix
index da0591a5c8e2..068223331ec8 100644
--- a/pkgs/by-name/gr/gridix/package.nix
+++ b/pkgs/by-name/gr/gridix/package.nix
@@ -11,16 +11,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "gridix";
-  version = "3.2.1";
+  version = "3.3.0";
 
   src = fetchFromGitHub {
     owner = "MCB-SMART-BOY";
     repo = "Gridix";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-OCwfDmJqjC2WVhYBdOwAIHH8sVLqhgcHJP5UIRHSv/Q=";
+    hash = "sha256-BkkthOEkwUkVcGZAjACUtcpTm5z1u3JV2yr1q/rdx6c=";
   };
 
-  cargoHash = "sha256-qpHFBr0OQGPOEk9PR40Xb8tqoW7fqwtMvfIfQt+6fJo=";
+  cargoHash = "sha256-Vijt/DSutqlgBcUBfLfkm5dfYKsjsgwueYqHTqdoDo0=";
 
   nativeBuildInputs = [
     pkg-config
