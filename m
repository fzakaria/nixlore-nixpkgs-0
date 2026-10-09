From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] k8sgpt: 0.4.39 -> 0.4.41
Date: Fri, 09 Oct 2026 21:21:59 +0000
Message-ID: <572249.patch.0f97ffdee31e@nixpkgs.nixlore.dev>
In-Reply-To: <572249@nixpkgs.nixlore.dev>
References: <572249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572249/commits/0f97ffdee31e03168417fc6b57dd73236f576797
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/k8/k8sgpt/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/k8/k8sgpt/package.nix b/pkgs/by-name/k8/k8sgpt/package.nix
index f6a9c9d4cf1c..c93a0786fa4b 100644
--- a/pkgs/by-name/k8/k8sgpt/package.nix
+++ b/pkgs/by-name/k8/k8sgpt/package.nix
@@ -9,7 +9,7 @@
 
 buildGoModule (finalAttrs: {
   pname = "k8sgpt";
-  version = "0.4.39";
+  version = "0.4.41";
 
   nativeBuildInputs = [
     installShellFiles
@@ -19,10 +19,10 @@ buildGoModule (finalAttrs: {
     owner = "k8sgpt-ai";
     repo = "k8sgpt";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-wWkk6Qu385DRjdDVW143MfhRVc+KGKb20/9iFs1F0eM=";
+    hash = "sha256-WzC101ruYwOS/JevTLmA4raMK2tIQxD0ABFTcTdPrG0=";
   };
 
-  vendorHash = "sha256-osPj6FfAbUI1/NpvbxiSAbFKf01D6o9IWylIFdW9ihQ=";
+  vendorHash = "sha256-mDqO39Eyz2BhEhLhS7ux2GjrKefNnLyZu/HHVxEYNEE=";
 
   # https://nixos.org/manual/nixpkgs/stable/#var-go-CGO_ENABLED
   env.CGO_ENABLED = 0;
