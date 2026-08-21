From: "06kellyjac" <dev@j-k.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] terragrunt: apply strictDeps and __structuredAttrs
Date: Fri, 21 Aug 2026 16:09:23 +0000
Message-ID: <555124.patch.5487397f7e02@nixpkgs.nixlore.dev>
In-Reply-To: <555124@nixpkgs.nixlore.dev>
References: <555124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555124/commits/5487397f7e020b339524a9f00014d5e01042c457
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/terragrunt/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/te/terragrunt/package.nix b/pkgs/by-name/te/terragrunt/package.nix
index f1869b4e387e..9991f96ff43a 100644
--- a/pkgs/by-name/te/terragrunt/package.nix
+++ b/pkgs/by-name/te/terragrunt/package.nix
@@ -9,6 +9,9 @@ buildGoModule (finalAttrs: {
   pname = "terragrunt";
   version = "1.1.3";
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "gruntwork-io";
     repo = "terragrunt";
