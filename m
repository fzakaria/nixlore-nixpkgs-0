From: "06kellyjac" <dev@j-k.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] terragrunt: make ldflags more consistent with nixpkgs
Date: Fri, 21 Aug 2026 16:09:24 +0000
Message-ID: <555124.patch.944e5f0539a8@nixpkgs.nixlore.dev>
In-Reply-To: <555124@nixpkgs.nixlore.dev>
References: <555124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555124/commits/944e5f0539a81b410e712b041d936831cb13be8e
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/terragrunt/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/te/terragrunt/package.nix b/pkgs/by-name/te/terragrunt/package.nix
index 9991f96ff43a..e066e27979a3 100644
--- a/pkgs/by-name/te/terragrunt/package.nix
+++ b/pkgs/by-name/te/terragrunt/package.nix
@@ -37,8 +37,8 @@ buildGoModule (finalAttrs: {
 
   ldflags = [
     "-s"
+    "-w"
     "-X github.com/gruntwork-io/terragrunt/internal/version.Version=v${finalAttrs.version}"
-    "-extldflags '-static'"
   ];
 
   nativeInstallCheckInputs = [
