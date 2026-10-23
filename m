From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] terraform-mcp-server: 1.3.0 -> 1.4.0
Date: Fri, 23 Oct 2026 19:24:08 +0000
Message-ID: <578007.patch.e277a504294c@nixpkgs.nixlore.dev>
In-Reply-To: <578007@nixpkgs.nixlore.dev>
References: <578007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578007/commits/e277a504294c458122624d16e942ca01f55afd2a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/terraform-mcp-server/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/te/terraform-mcp-server/package.nix b/pkgs/by-name/te/terraform-mcp-server/package.nix
index 842e1fd4236f..e5a6a2e3a604 100644
--- a/pkgs/by-name/te/terraform-mcp-server/package.nix
+++ b/pkgs/by-name/te/terraform-mcp-server/package.nix
@@ -6,16 +6,16 @@
 }:
 buildGoModule (finalAttrs: {
   pname = "terraform-mcp-server";
-  version = "1.3.0";
+  version = "1.4.0";
 
   src = fetchFromGitHub {
     owner = "hashicorp";
     repo = "terraform-mcp-server";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ENRkWogXLdXAlJbyFbNMxLBNUTOHiWgvxQkEX7kLo/8=";
+    hash = "sha256-m5HbmFAebzErU8H5tKGZMUfkBRQ4D3jH//CzZ9DqwXA=";
   };
 
-  vendorHash = "sha256-aW4EvF9/oDGRi9B8wyyfxjphtUksuNee4ubX+iY6FfU=";
+  vendorHash = "sha256-rWboeGocBPRXX3kpp1r0Xk4Wf7tpHXAZorI1biK3Sr8=";
 
   ldflags = [
     "-X main.version=${finalAttrs.version}"
