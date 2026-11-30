From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zircolite: 4.7.1 -> 4.9.0
Date: Mon, 30 Nov 2026 11:43:16 +0000
Message-ID: <595524.patch.982491c3fcf2@nixpkgs.nixlore.dev>
In-Reply-To: <595524@nixpkgs.nixlore.dev>
References: <595524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595524/commits/982491c3fcf29f43609e0107c6da46215a1bb70d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/zi/zircolite/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/zi/zircolite/package.nix b/pkgs/by-name/zi/zircolite/package.nix
index 878d43d752a3..5cd9d121a1ac 100644
--- a/pkgs/by-name/zi/zircolite/package.nix
+++ b/pkgs/by-name/zi/zircolite/package.nix
@@ -7,14 +7,14 @@
 
 python3.pkgs.buildPythonApplication (finalAttrs: {
   pname = "zircolite";
-  version = "4.7.1";
+  version = "4.9.0";
   pyproject = false;
 
   src = fetchFromGitHub {
     owner = "wagga40";
     repo = "Zircolite";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-BnWjlUJ+kL7KO3dsZ1gEUqhiv4ncbuf+nWiYzuFytrU=";
+    hash = "sha256-03vXExGRQLbcQLLBlG8OKocv3DFHd5xv8ZB2cYIfJfU=";
   };
 
   __darwinAllowLocalNetworking = true;
