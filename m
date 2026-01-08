From: "Florian Klink" <flokli@flokli.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] grafana-alloy: 1.12.1 -> 1.12.2
Date: Thu, 08 Jan 2026 00:08:49 +0000
Message-ID: <477910.patch.980aed7965e8@nixpkgs.nixlore.dev>
In-Reply-To: <477910@nixpkgs.nixlore.dev>
References: <477910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477910/commits/980aed7965e83d002a2e2e1ed067d219cbaea2df
X-GitHub-Login: simonswine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Produced by invoking

```
nix-shell maintainers/scripts/update.nix --argstr package grafana-alloy
```
---
 pkgs/by-name/gr/grafana-alloy/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/gr/grafana-alloy/package.nix b/pkgs/by-name/gr/grafana-alloy/package.nix
index 7e214ba56ee8..b2b3f4a553a5 100644
--- a/pkgs/by-name/gr/grafana-alloy/package.nix
+++ b/pkgs/by-name/gr/grafana-alloy/package.nix
@@ -17,17 +17,17 @@
 
 buildGoModule (finalAttrs: rec {
   pname = "grafana-alloy";
-  version = "1.12.1";
+  version = "1.12.2";
   src = fetchFromGitHub {
     owner = "grafana";
     repo = "alloy";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-DfezWaLbCty8FiFA+oEqiDoZ1QKIdYGtywQ6t2vm/N0=";
+    hash = "sha256-C/yqsUjEwKnGRkxMOQkKfGdeERbvO/e7D7c3CyJ+cVY=";
   };
 
   npmDeps = fetchNpmDeps {
     src = "${finalAttrs.src}/internal/web/ui";
-    hash = "sha256-mEcPH+kuj+o60sK+JsRAwHauT7vHnZQZ+KBhKcDSeok=";
+    hash = "sha256-3J1Slka5bi+72NUaHBmDTtG1faJWRkOlkClKnUyiUsk=";
   };
 
   frontend = buildNpmPackage {
@@ -48,7 +48,7 @@ buildGoModule (finalAttrs: rec {
   };
 
   proxyVendor = true;
-  vendorHash = "sha256-pZNPJ4rSsvOHubCYKx+CblOUwI6eb6ckHwzRRtyRNu4=";
+  vendorHash = "sha256-Bq/6ld2LldSDhksNqGMHXZAeNHh74D07o2ETpQqMcP4=";
 
   nativeBuildInputs = [
     installShellFiles
