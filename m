From: "vomba" <hani.harzallah@elastisys.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] kubernetes-helmPlugins: update helm-secrets plugins to 4.7.9
Date: Sat, 08 Aug 2026 09:19:23 +0000
Message-ID: <550436.patch.ec952a2cd5ad@nixpkgs.nixlore.dev>
In-Reply-To: <550436@nixpkgs.nixlore.dev>
References: <550436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550436/commits/ec952a2cd5adb3bc0712ed692fb09fe6296a4b5c
X-GitHub-Login: vomba
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update the CLI, getter, and post-renderer together from 4.7.7 to 4.7.9. This includes Helm version detection and nested getter GPG-key fixes.

https://github.com/jkroepke/helm-secrets/releases/tag/v4.7.9

Assisted-by: omp / OpenAI GPT-6.1-sol (openai-codex/gpt-6.1-sol)
---
 .../networking/cluster/helm/plugins/helm-secrets-getter.nix   | 4 ++--
 .../cluster/helm/plugins/helm-secrets-post-renderer.nix       | 4 ++--
 .../networking/cluster/helm/plugins/helm-secrets.nix          | 4 ++--
 3 files changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/applications/networking/cluster/helm/plugins/helm-secrets-getter.nix b/pkgs/applications/networking/cluster/helm/plugins/helm-secrets-getter.nix
index 1bb49a93b378..969d961bcda3 100644
--- a/pkgs/applications/networking/cluster/helm/plugins/helm-secrets-getter.nix
+++ b/pkgs/applications/networking/cluster/helm/plugins/helm-secrets-getter.nix
@@ -13,13 +13,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "helm-secrets-getter";
-  version = "4.7.7";
+  version = "4.7.9";
 
   src = fetchFromGitHub {
     owner = "jkroepke";
     repo = "helm-secrets";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-TfVKrSkr5kAwGZ6HR6m6sX3VN9LEPQYvjshYpD+R6XI=";
+    hash = "sha256-MXeuc54StPKWhflbdEoTuDh1hOx0CZeLXtpGa9Lzm/c=";
   };
 
   nativeBuildInputs = [ makeWrapper ];
diff --git a/pkgs/applications/networking/cluster/helm/plugins/helm-secrets-post-renderer.nix b/pkgs/applications/networking/cluster/helm/plugins/helm-secrets-post-renderer.nix
index a7c4b5f5e936..cdb50a68e444 100644
--- a/pkgs/applications/networking/cluster/helm/plugins/helm-secrets-post-renderer.nix
+++ b/pkgs/applications/networking/cluster/helm/plugins/helm-secrets-post-renderer.nix
@@ -20,13 +20,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "helm-secrets-post-renderer";
-  version = "4.7.7";
+  version = "4.7.9";
 
   src = fetchFromGitHub {
     owner = "jkroepke";
     repo = "helm-secrets";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-TfVKrSkr5kAwGZ6HR6m6sX3VN9LEPQYvjshYpD+R6XI=";
+    hash = "sha256-MXeuc54StPKWhflbdEoTuDh1hOx0CZeLXtpGa9Lzm/c=";
   };
 
   nativeBuildInputs = [ makeWrapper ];
diff --git a/pkgs/applications/networking/cluster/helm/plugins/helm-secrets.nix b/pkgs/applications/networking/cluster/helm/plugins/helm-secrets.nix
index 0a72cad9277f..431cfd3cd6cd 100644
--- a/pkgs/applications/networking/cluster/helm/plugins/helm-secrets.nix
+++ b/pkgs/applications/networking/cluster/helm/plugins/helm-secrets.nix
@@ -13,13 +13,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "helm-secrets";
-  version = "4.7.7";
+  version = "4.7.9";
 
   src = fetchFromGitHub {
     owner = "jkroepke";
     repo = "helm-secrets";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-TfVKrSkr5kAwGZ6HR6m6sX3VN9LEPQYvjshYpD+R6XI=";
+    hash = "sha256-MXeuc54StPKWhflbdEoTuDh1hOx0CZeLXtpGa9Lzm/c=";
   };
 
   nativeBuildInputs = [ makeWrapper ];
