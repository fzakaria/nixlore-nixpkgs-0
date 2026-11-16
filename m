From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kubetrim: 0.0.2 -> 0.0.3
Date: Mon, 16 Nov 2026 14:12:53 +0000
Message-ID: <589042.patch.a0eb0a8c2e0e@nixpkgs.nixlore.dev>
In-Reply-To: <589042@nixpkgs.nixlore.dev>
References: <589042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589042/commits/a0eb0a8c2e0e2eeb4ebd7359a6f2eb8f48b10130
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ku/kubetrim/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ku/kubetrim/package.nix b/pkgs/by-name/ku/kubetrim/package.nix
index 97f2120698bf..ac757bf1cc02 100644
--- a/pkgs/by-name/ku/kubetrim/package.nix
+++ b/pkgs/by-name/ku/kubetrim/package.nix
@@ -6,16 +6,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "kubetrim";
-  version = "0.0.2";
+  version = "0.0.3";
 
   src = fetchFromGitHub {
     owner = "alexellis";
     repo = "kubetrim";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-XYsj4wbVNPfPht9Odqk2FjlhS2uJUQS7vLRUd5rAht4=";
+    hash = "sha256-uUSvLSk8GiR316CoSCY2eJo3gaa7TYhk/izHiqzLSRs=";
   };
 
-  vendorHash = "sha256-m9OuVFlD4F170Q6653HdvUhdULjR2cAttLsUN03XIXo=";
+  vendorHash = null;
 
   ldflags = [
     "-s"
