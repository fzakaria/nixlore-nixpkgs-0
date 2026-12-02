From: "Audrey Dutcher" <audrey@rhelmot.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mermaid-cli: 12.0.0 -> 12.2.0
Date: Wed, 02 Dec 2026 22:09:18 +0000
Message-ID: <596825.patch.9625981516e2@nixpkgs.nixlore.dev>
In-Reply-To: <596825@nixpkgs.nixlore.dev>
References: <596825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596825/commits/9625981516e2ee28a4765be3eed6656350e9b95f
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/me/mermaid-cli/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/me/mermaid-cli/package.nix b/pkgs/by-name/me/mermaid-cli/package.nix
index 1d7c111399b4..7b8c1dad2f57 100644
--- a/pkgs/by-name/me/mermaid-cli/package.nix
+++ b/pkgs/by-name/me/mermaid-cli/package.nix
@@ -7,7 +7,7 @@
   nix-update-script,
 }:
 let
-  version = "12.0.0";
+  version = "12.2.0";
 in
 buildNpmPackage {
   pname = "mermaid-cli";
@@ -17,14 +17,14 @@ buildNpmPackage {
     owner = "mermaid-js";
     repo = "mermaid-cli";
     rev = version;
-    hash = "sha256-8CPcwqWz7A91Qyp9fpObv1m7K8H6A0c8UULjj1XlB+c=";
+    hash = "sha256-5u1iVZvfuHhqnzeZY0Wy/UOiJxsa2L0PUni4Xu2ZzVs=";
   };
 
   patches = [
     ./remove-puppeteer-from-dev-deps.patch # https://github.com/mermaid-js/mermaid-cli/issues/830
   ];
 
-  npmDepsHash = "sha256-Y1w7oMGDUU7fNFijbjNbnlhY9nEMSR7ilNC3RnlLMaU=";
+  npmDepsHash = "sha256-DuscOTaZj4Uuk1s547t2erehFPZVcRKt815gbsOZN2o=";
 
   env = {
     PUPPETEER_SKIP_DOWNLOAD = true;
