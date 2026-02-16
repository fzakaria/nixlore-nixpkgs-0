From: "Niklas Korz" <niklas@niklaskorz.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] n8n: 2.6.4 -> 2.8.2
Date: Mon, 16 Feb 2026 09:41:49 +0000
Message-ID: <490983.patch.0dfd3a5d37a4@nixpkgs.nixlore.dev>
In-Reply-To: <490983@nixpkgs.nixlore.dev>
References: <490983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490983/commits/0dfd3a5d37a4b41c1aaf5b4042588d39861c1fa6
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelogs:

- https://github.com/n8n-io/n8n/releases/tag/n8n%402.7.0
- https://github.com/n8n-io/n8n/releases/tag/n8n%402.7.1
- https://github.com/n8n-io/n8n/releases/tag/n8n%402.7.2
- https://github.com/n8n-io/n8n/releases/tag/n8n%402.7.3
- https://github.com/n8n-io/n8n/releases/tag/n8n%402.8.0
- https://github.com/n8n-io/n8n/releases/tag/n8n%402.8.1
- https://github.com/n8n-io/n8n/releases/tag/n8n%402.8.2
---
 pkgs/by-name/n8/n8n/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/n8/n8n/package.nix b/pkgs/by-name/n8/n8n/package.nix
index 69bccd10211e..35c4f332dcd0 100644
--- a/pkgs/by-name/n8/n8n/package.nix
+++ b/pkgs/by-name/n8/n8n/package.nix
@@ -25,20 +25,20 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "n8n";
-  version = "2.6.4";
+  version = "2.8.2";
 
   src = fetchFromGitHub {
     owner = "n8n-io";
     repo = "n8n";
     tag = "n8n@${finalAttrs.version}";
-    hash = "sha256-t3zwxyjiocVoq7wbH4WYiUggaZFHlV9/vzrIorH7jPc=";
+    hash = "sha256-id7B5bawYPzbxzymSErHLBsbVDsqIEP5jr8Gs9dGFSc=";
   };
 
   pnpmDeps = fetchPnpmDeps {
     inherit (finalAttrs) pname version src;
     pnpm = pnpm_10;
     fetcherVersion = 3;
-    hash = "sha256-vjgteuMd+lkEL9vT1Ngndk8G3Ad1esa1NBPpEHBFmDg=";
+    hash = "sha256-gX4pYiztKIRFbJNZhtQviWpp80teOzX1JaYKylGe4TY=";
   };
 
   nativeBuildInputs = [
