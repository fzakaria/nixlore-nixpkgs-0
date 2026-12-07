From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] immudb: 1.11.2 -> 1.12.1
Date: Mon, 07 Dec 2026 10:48:42 +0000
Message-ID: <598710.patch.31d5a6462748@nixpkgs.nixlore.dev>
In-Reply-To: <598710@nixpkgs.nixlore.dev>
References: <598710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598710/commits/31d5a6462748bcae0aa0924a2ebd07c9855cc48e
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 26809ffafca09c43f3e4331fb48108047aaa6eef)
---
 pkgs/by-name/im/immudb/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/im/immudb/package.nix b/pkgs/by-name/im/immudb/package.nix
index 21f400c19f6a..1874325c36e5 100644
--- a/pkgs/by-name/im/immudb/package.nix
+++ b/pkgs/by-name/im/immudb/package.nix
@@ -15,13 +15,13 @@ let
 in
 buildGoModule (finalAttrs: {
   pname = "immudb";
-  version = "1.11.2";
+  version = "1.12.1";
 
   src = fetchFromGitHub {
     owner = "codenotary";
     repo = "immudb";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-hiqnz5qoYKwRsOdv5j8LtphycqTFw9FI2vc7vXMXgv8=";
+    hash = "sha256-iZOcWbR2ly9xBzUbR4PFSeofkgW5dG+9WlQFR3WkMR0=";
   };
 
   postPatch = ''
@@ -39,7 +39,7 @@ buildGoModule (finalAttrs: {
     go generate -mod=mod -tags webconsole ./webconsole
   '';
 
-  vendorHash = "sha256-Z/OpODVgqKkIJQdRb8TPu3YIm+5xwYmbAaxkPc1djsM=";
+  vendorHash = "sha256-9t0C11DKL1OQqXXQTNk2QySbLwZF7j3mwFG95i6h9gw=";
 
   nativeBuildInputs = [ installShellFiles ];
 
