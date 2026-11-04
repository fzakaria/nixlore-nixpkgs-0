From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] terraform-mcp-server: 1.4.0 -> 1.4.1
Date: Wed, 04 Nov 2026 15:51:27 +0000
Message-ID: <583215.patch.db2dc43abf98@nixpkgs.nixlore.dev>
In-Reply-To: <583215@nixpkgs.nixlore.dev>
References: <583215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583215/commits/db2dc43abf987f87f20341f0ce8cdcc4d5142ee9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/terraform-mcp-server/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/te/terraform-mcp-server/package.nix b/pkgs/by-name/te/terraform-mcp-server/package.nix
index e5a6a2e3a604..e6b2dfab8528 100644
--- a/pkgs/by-name/te/terraform-mcp-server/package.nix
+++ b/pkgs/by-name/te/terraform-mcp-server/package.nix
@@ -6,13 +6,13 @@
 }:
 buildGoModule (finalAttrs: {
   pname = "terraform-mcp-server";
-  version = "1.4.0";
+  version = "1.4.1";
 
   src = fetchFromGitHub {
     owner = "hashicorp";
     repo = "terraform-mcp-server";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-m5HbmFAebzErU8H5tKGZMUfkBRQ4D3jH//CzZ9DqwXA=";
+    hash = "sha256-PxcoC1OPoS5aou9gsm3Z1UyIYhCKECD2RkEHO0PPZ4E=";
   };
 
   vendorHash = "sha256-rWboeGocBPRXX3kpp1r0Xk4Wf7tpHXAZorI1biK3Sr8=";
