From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tektoncd-cli-pac: 0.39.0 -> 0.37.2
Date: Thu, 13 Nov 2025 02:13:43 +0000
Message-ID: <461118.patch.2f9cd368b7e0@nixpkgs.nixlore.dev>
In-Reply-To: <461118@nixpkgs.nixlore.dev>
References: <461118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461118/commits/2f9cd368b7e0d90c5fe58fe48303d874bd1c48be
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/tektoncd-cli-pac/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/te/tektoncd-cli-pac/package.nix b/pkgs/by-name/te/tektoncd-cli-pac/package.nix
index 22ace41e9b2f..36f258fd3aec 100644
--- a/pkgs/by-name/te/tektoncd-cli-pac/package.nix
+++ b/pkgs/by-name/te/tektoncd-cli-pac/package.nix
@@ -10,13 +10,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "tektoncd-cli-pac";
-  version = "0.39.0";
+  version = "0.37.2";
 
   src = fetchFromGitHub {
     owner = "openshift-pipelines";
     repo = "pipelines-as-code";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-39jVFnLEUQHakVcSkrjrTRANp6D8FAoy+kIGi/QL5gk=";
+    hash = "sha256-rLz/vwvGF6WDc9gsjCSNsb8E7hpssAJ9D6EdDs7S1ck=";
   };
 
   vendorHash = null;
