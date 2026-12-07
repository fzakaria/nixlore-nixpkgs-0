From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] immudb: 1.12.1 -> 1.12.3
Date: Mon, 07 Dec 2026 18:35:57 +0000
Message-ID: <598872.patch.77b87143da40@nixpkgs.nixlore.dev>
In-Reply-To: <598872@nixpkgs.nixlore.dev>
References: <598872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598872/commits/77b87143da401818b575edd1135d326214ae80d0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/im/immudb/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/im/immudb/package.nix b/pkgs/by-name/im/immudb/package.nix
index 1874325c36e5..198a378d637f 100644
--- a/pkgs/by-name/im/immudb/package.nix
+++ b/pkgs/by-name/im/immudb/package.nix
@@ -15,13 +15,13 @@ let
 in
 buildGoModule (finalAttrs: {
   pname = "immudb";
-  version = "1.12.1";
+  version = "1.12.3";
 
   src = fetchFromGitHub {
     owner = "codenotary";
     repo = "immudb";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-iZOcWbR2ly9xBzUbR4PFSeofkgW5dG+9WlQFR3WkMR0=";
+    hash = "sha256-Vq3bbTfJDrceLpzwAy1GaSwqT3gr1rkm5UYytsznzeo=";
   };
 
   postPatch = ''
@@ -39,7 +39,7 @@ buildGoModule (finalAttrs: {
     go generate -mod=mod -tags webconsole ./webconsole
   '';
 
-  vendorHash = "sha256-9t0C11DKL1OQqXXQTNk2QySbLwZF7j3mwFG95i6h9gw=";
+  vendorHash = "sha256-9LQfl2sg3vSGqK9rBrD9ADgS8zOMurii3BiKMlYhMs8=";
 
   nativeBuildInputs = [ installShellFiles ];
 
