From: "yvnth" <yvnth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] just: 1.51.0 -> 1.52.0
Date: Tue, 16 Jun 2026 19:40:46 +0000
Message-ID: <532433.patch.237e6241f40d@nixpkgs.nixlore.dev>
In-Reply-To: <532433@nixpkgs.nixlore.dev>
References: <532433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532433/commits/237e6241f40d63da69557fa76ed46e457d54b160
X-GitHub-Login: yvnth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ju/just/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ju/just/package.nix b/pkgs/by-name/ju/just/package.nix
index 045f45d4e8d2..839b607fe201 100644
--- a/pkgs/by-name/ju/just/package.nix
+++ b/pkgs/by-name/ju/just/package.nix
@@ -17,7 +17,7 @@
   withDocumentation ? stdenv.buildPlatform.canExecute stdenv.hostPlatform,
 }:
 let
-  version = "1.51.0";
+  version = "1.52.0";
 in
 rustPlatform.buildRustPackage {
   inherit version;
@@ -36,10 +36,10 @@ rustPlatform.buildRustPackage {
     owner = "casey";
     repo = "just";
     tag = version;
-    hash = "sha256-urD9R/qn7rwtzaVP65angk7z4bwxlP3w5G5Aa5tVmuw=";
+    hash = "sha256-mMsG/E50HfY1JBZJvJX3IU1zLScIHthSQL1lraTla88=";
   };
 
-  cargoHash = "sha256-war9yybsyfsm/wNlY+/fiN8pxxQwNLMogqe5u+jHNaw=";
+  cargoHash = "sha256-GMMZzcfT6CXe2aJt/0LyrwexZz7K5anHfUm+/XEjsxc=";
 
   nativeBuildInputs =
     lib.optionals (installShellCompletions || installManPages) [ installShellFiles ]
