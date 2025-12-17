From: "Zhong Jianxin" <azuwis@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] sbom2dot: Remove meta.mainProgram override, already set in python3Packages.sbom2dot
Date: Wed, 17 Dec 2025 11:18:13 +0000
Message-ID: <471631.patch.6c15a7b11d1a@nixpkgs.nixlore.dev>
In-Reply-To: <471631@nixpkgs.nixlore.dev>
References: <471631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471631/commits/6c15a7b11d1a252a231e0ffc42956ec235ded793
X-GitHub-Login: azuwis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sb/sbom2dot/package.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/by-name/sb/sbom2dot/package.nix b/pkgs/by-name/sb/sbom2dot/package.nix
index f7f95abe2661..0b3d64c3dafc 100644
--- a/pkgs/by-name/sb/sbom2dot/package.nix
+++ b/pkgs/by-name/sb/sbom2dot/package.nix
@@ -2,6 +2,4 @@
   python3Packages,
 }:
 
-(python3Packages.toPythonApplication python3Packages.sbom2dot).overrideAttrs (previousAttrs: {
-  meta.mainProgram = "sbom2dot";
-})
+python3Packages.toPythonApplication python3Packages.sbom2dot
