From: "Ivan Bastrakov" <bastaynav@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode-extensions.vscode-icons-team.vscode-icons: 12.14.0 -> 12.15.0
Date: Sat, 15 Nov 2025 10:58:57 +0000
Message-ID: <461880.patch.b6150b6f75a5@nixpkgs.nixlore.dev>
In-Reply-To: <461880@nixpkgs.nixlore.dev>
References: <461880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461880/commits/b6150b6f75a5aee607bb6813e67d41cabdbe2486
X-GitHub-Login: bastaynav
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../extensions/vscode-icons-team.vscode-icons/default.nix   | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/editors/vscode/extensions/vscode-icons-team.vscode-icons/default.nix b/pkgs/applications/editors/vscode/extensions/vscode-icons-team.vscode-icons/default.nix
index c03eb816f3bb..698c58cfc28d 100644
--- a/pkgs/applications/editors/vscode/extensions/vscode-icons-team.vscode-icons/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/vscode-icons-team.vscode-icons/default.nix
@@ -14,19 +14,19 @@ let
   vsix = stdenvNoCC.mkDerivation (finalAttrs: {
     name = "vscode-icons-${finalAttrs.version}.zip";
     pname = "vscode-icons-vsix";
-    version = "12.14.0";
+    version = "12.15.0";
 
     src = fetchFromGitHub {
       owner = "vscode-icons";
       repo = "vscode-icons";
       tag = "v${finalAttrs.version}";
-      hash = "sha256-uxGKgqAllwW3MG89mvZ/M6So+vtpHVUDLCnVHKYfMOA=";
+      hash = "sha256-HYMXcmK2cW01PsjwMr+SGq94oFWEXvdny6IFnXMBdKA=";
     };
 
     npmDeps = fetchNpmDeps {
       name = "${finalAttrs.pname}-npm-deps";
       inherit (finalAttrs) src;
-      hash = "sha256-QLla/7hBIi7REhix+cXscdDHy+wzVXItQypeU+NUHQo=";
+      hash = "sha256-3Jt9JKbu5QxZynbkgQX/So3PWeJDdxIU5TVM4nfvgcQ=";
     };
 
     nativeBuildInputs = [
