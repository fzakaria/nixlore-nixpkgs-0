From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tochd: 0.13-unstable-2024-06-08 -> 0.13
Date: Thu, 27 Nov 2025 15:23:42 +0000
Message-ID: <465642.patch.be36ee610a7f@nixpkgs.nixlore.dev>
In-Reply-To: <465642@nixpkgs.nixlore.dev>
References: <465642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465642/commits/be36ee610a7fb0c76c884277e4887bef267b9d6f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/to/tochd/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/to/tochd/package.nix b/pkgs/by-name/to/tochd/package.nix
index e3f2a6a5e846..668d2d641e15 100644
--- a/pkgs/by-name/to/tochd/package.nix
+++ b/pkgs/by-name/to/tochd/package.nix
@@ -8,7 +8,7 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "tochd";
-  version = "0.13-unstable-2024-06-08";
+  version = "0.13";
   pyproject = true;
 
   src = fetchFromGitHub {
