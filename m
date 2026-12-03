From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ecspresso: 3.0.0 -> 3.0.1
Date: Thu, 03 Dec 2026 03:07:55 +0000
Message-ID: <596899.patch.18aa4e989d0e@nixpkgs.nixlore.dev>
In-Reply-To: <596899@nixpkgs.nixlore.dev>
References: <596899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596899/commits/18aa4e989d0e0e8b4e836632ad523fa3d2f3e246
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ec/ecspresso/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ec/ecspresso/package.nix b/pkgs/by-name/ec/ecspresso/package.nix
index 8563192e1762..8069debc4064 100644
--- a/pkgs/by-name/ec/ecspresso/package.nix
+++ b/pkgs/by-name/ec/ecspresso/package.nix
@@ -7,20 +7,20 @@
 
 buildGoModule (finalAttrs: {
   pname = "ecspresso";
-  version = "3.0.0";
+  version = "3.0.1";
 
   src = fetchFromGitHub {
     owner = "kayac";
     repo = "ecspresso";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-uccB+TDG5Mn5u/NAAtHIDxsPaGdAzN282HyqO4XXY0Q=";
+    hash = "sha256-9AybIeoM07/UrdQn99jKWFlIziqTocHkpSLiJMJaZ4k=";
   };
 
   subPackages = [
     "cmd/ecspresso"
   ];
 
-  vendorHash = "sha256-5ihAIIO/8wboyek2+oyhUHcaUUFZvPgPveG3+R78YRI=";
+  vendorHash = "sha256-7QGOEB06nvPCwXjeh0LJQPV0HYDlGJALrhzeSqCqWUw=";
 
   ldflags = [
     "-s"
