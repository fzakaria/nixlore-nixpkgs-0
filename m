From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lazyssh: 0.2.0 -> 0.2.1
Date: Sun, 21 Sep 2025 03:20:44 +0000
Message-ID: <444849.patch.9073dbe49a9f@nixpkgs.nixlore.dev>
In-Reply-To: <444849@nixpkgs.nixlore.dev>
References: <444849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444849/commits/9073dbe49a9fad455ae4cd14d3e561348d130f53
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/la/lazyssh/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/la/lazyssh/package.nix b/pkgs/by-name/la/lazyssh/package.nix
index d4ad0f548efc..f27a88834072 100644
--- a/pkgs/by-name/la/lazyssh/package.nix
+++ b/pkgs/by-name/la/lazyssh/package.nix
@@ -7,16 +7,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "lazyssh";
-  version = "0.2.0";
+  version = "0.2.1";
 
   src = fetchFromGitHub {
     owner = "Adembc";
     repo = "lazyssh";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-0R/H+HaJ13dQhLbFgLAvv4MhXADT3UqWeyTgegKjFxM=";
+    hash = "sha256-g+arg/fB8YUmMtgVv5dmaYvj0uI1OeFngrHJAcKJkLU=";
   };
 
-  vendorHash = "sha256-/RgjcAy2H9sWMWDA3QxMkT4LkzxvZqOZzKeR9u9bsH0=";
+  vendorHash = "sha256-OMlpqe7FJDqgppxt4t8lJ1KnXICOh6MXVXoKkYJ74Ks=";
 
   ldflags = [
     "-X=main.version=${finalAttrs.version}"
