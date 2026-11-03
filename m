From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] basicswap: 0.19.0 -> 0.19.1
Date: Tue, 03 Nov 2026 05:17:01 +0000
Message-ID: <582553.patch.3dbe48d8f822@nixpkgs.nixlore.dev>
In-Reply-To: <582553@nixpkgs.nixlore.dev>
References: <582553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582553/commits/3dbe48d8f822d77c560b9e03b70da63a1e2aacc7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ba/basicswap/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ba/basicswap/package.nix b/pkgs/by-name/ba/basicswap/package.nix
index 629eefe8daaf..2ea93f6e6a36 100644
--- a/pkgs/by-name/ba/basicswap/package.nix
+++ b/pkgs/by-name/ba/basicswap/package.nix
@@ -56,14 +56,14 @@ let
 in
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "basicswap";
-  version = "0.19.0";
+  version = "0.19.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "basicswap";
     repo = "basicswap";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-2k9Jcsgb1GyN8Sx8lDS9Ql15kVjIXx7LuEeLbzNcQKc=";
+    hash = "sha256-oqBbS76ce7ab8A+BfW4nTQbIFWKLBi0bYWwIqk4Ynrg=";
   };
 
   postPatch = ''
