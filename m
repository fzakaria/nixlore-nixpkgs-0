From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dyndnsc: 0.6.1-unstable-2024-02-25 -> 0.6.1
Date: Mon, 25 Aug 2025 09:43:48 +0000
Message-ID: <436732.patch.6f2d09300f0f@nixpkgs.nixlore.dev>
In-Reply-To: <436732@nixpkgs.nixlore.dev>
References: <436732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436732/commits/6f2d09300f0f3b92836fda954d8d1ab622f190bb
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dy/dyndnsc/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/dy/dyndnsc/package.nix b/pkgs/by-name/dy/dyndnsc/package.nix
index 50735f10845d..fd1f0f4ef3c4 100644
--- a/pkgs/by-name/dy/dyndnsc/package.nix
+++ b/pkgs/by-name/dy/dyndnsc/package.nix
@@ -6,7 +6,7 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "dyndnsc";
-  version = "0.6.1-unstable-2024-02-25";
+  version = "0.6.1";
   pyproject = true;
 
   src = fetchFromGitHub {
