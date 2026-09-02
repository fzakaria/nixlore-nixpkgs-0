From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] waypaper: 2.8 -> 2.9
Date: Wed, 02 Sep 2026 07:29:43 +0000
Message-ID: <559028.patch.6d3762f06d64@nixpkgs.nixlore.dev>
In-Reply-To: <559028@nixpkgs.nixlore.dev>
References: <559028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559028/commits/6d3762f06d649a3b358cd12847d6a74ba4212691
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wa/waypaper/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/wa/waypaper/package.nix b/pkgs/by-name/wa/waypaper/package.nix
index 94fe078ea704..68285f3526d3 100644
--- a/pkgs/by-name/wa/waypaper/package.nix
+++ b/pkgs/by-name/wa/waypaper/package.nix
@@ -10,7 +10,7 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "waypaper";
-  version = "2.8";
+  version = "2.9";
   pyproject = true;
 
   src = fetchFromGitHub {
