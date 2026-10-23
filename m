From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] soft-serve: 0.12.3 -> 0.12.4
Date: Fri, 23 Oct 2026 13:07:37 +0000
Message-ID: <577853.patch.5ab97af85bf6@nixpkgs.nixlore.dev>
In-Reply-To: <577853@nixpkgs.nixlore.dev>
References: <577853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577853/commits/5ab97af85bf6276006d6609452af1a80abf74a62
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/so/soft-serve/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/so/soft-serve/package.nix b/pkgs/by-name/so/soft-serve/package.nix
index 716b760a106b..50fd80a76d22 100644
--- a/pkgs/by-name/so/soft-serve/package.nix
+++ b/pkgs/by-name/so/soft-serve/package.nix
@@ -10,16 +10,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "soft-serve";
-  version = "0.12.3";
+  version = "0.12.4";
 
   src = fetchFromGitHub {
     owner = "charmbracelet";
     repo = "soft-serve";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-uq6gWf61UFMtlSJ+IOMLYLHOPEHFDLJpaUVLCXfu9gg=";
+    hash = "sha256-IkKS2y0YLLamGxMAIwfD+otZPSJFyT3PyT07whkQaCY=";
   };
 
-  vendorHash = "sha256-6QYgEuWTYQwJ7zPAjVv+GZ/4lKJxiS5x4Rp69Gnjt5c=";
+  vendorHash = "sha256-SN1SZ/AXRDvyhHmRJJEwycYuqWU1ItB2O1n16nSLdMQ=";
 
   doCheck = false;
 
