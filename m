From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ark-pixel-font: use buildPythonApplication
Date: Tue, 30 Jun 2026 16:54:41 +0000
Message-ID: <537126.patch.3029930697ba@nixpkgs.nixlore.dev>
In-Reply-To: <537126@nixpkgs.nixlore.dev>
References: <537126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537126/commits/3029930697ba497cc6ec4e96405116be26bf7a80
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ar/ark-pixel-font/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ar/ark-pixel-font/package.nix b/pkgs/by-name/ar/ark-pixel-font/package.nix
index 57222b4739ea..d9d7734f12a6 100644
--- a/pkgs/by-name/ar/ark-pixel-font/package.nix
+++ b/pkgs/by-name/ar/ark-pixel-font/package.nix
@@ -5,7 +5,7 @@
   nix-update-script,
 }:
 
-python312Packages.buildPythonPackage rec {
+python312Packages.buildPythonApplication rec {
   pname = "ark-pixel-font";
   version = "2025.08.24";
   pyproject = false;
