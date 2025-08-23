From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gladtex: unstable-2023-01-22 -> 4.0
Date: Sat, 23 Aug 2025 18:06:26 +0000
Message-ID: <436254.patch.7bd3a48f6ed8@nixpkgs.nixlore.dev>
In-Reply-To: <436254@nixpkgs.nixlore.dev>
References: <436254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436254/commits/7bd3a48f6ed81e901777ee8dd6efc1c8406168f4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gl/gladtex/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/gl/gladtex/package.nix b/pkgs/by-name/gl/gladtex/package.nix
index 757bb8998074..f41fcfb9a821 100644
--- a/pkgs/by-name/gl/gladtex/package.nix
+++ b/pkgs/by-name/gl/gladtex/package.nix
@@ -6,7 +6,7 @@
 
 python3Packages.buildPythonPackage {
   pname = "gladtex";
-  version = "unstable-2023-01-22";
+  version = "4.0";
   pyproject = true;
 
   src = fetchFromGitHub {
