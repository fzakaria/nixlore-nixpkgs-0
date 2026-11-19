From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sideband: 2.2.0 -> 2.3.0
Date: Thu, 19 Nov 2026 12:31:23 +0000
Message-ID: <590412.patch.184362c8c663@nixpkgs.nixlore.dev>
In-Reply-To: <590412@nixpkgs.nixlore.dev>
References: <590412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590412/commits/184362c8c663cd161046a9179fbdaf74281623ec
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/si/sideband/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/si/sideband/package.nix b/pkgs/by-name/si/sideband/package.nix
index f4909436853a..66d3176947f9 100644
--- a/pkgs/by-name/si/sideband/package.nix
+++ b/pkgs/by-name/si/sideband/package.nix
@@ -7,7 +7,7 @@
 
 python313Packages.buildPythonApplication (finalAttrs: {
   pname = "sideband";
-  version = "2.2.0";
+  version = "2.3.0";
   pyproject = true;
 
   src = fetchFromGitHub {
