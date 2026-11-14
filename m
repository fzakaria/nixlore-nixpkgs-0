From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] basicswap: 0.19.1 -> 0.19.2
Date: Sat, 14 Nov 2026 23:38:54 +0000
Message-ID: <588398.patch.2ed14d3e2cf2@nixpkgs.nixlore.dev>
In-Reply-To: <588398@nixpkgs.nixlore.dev>
References: <588398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588398/commits/2ed14d3e2cf293d6bf0e1f708f2844c491f761bf
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ba/basicswap/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ba/basicswap/package.nix b/pkgs/by-name/ba/basicswap/package.nix
index 2ea93f6e6a36..c6a5f7babd8d 100644
--- a/pkgs/by-name/ba/basicswap/package.nix
+++ b/pkgs/by-name/ba/basicswap/package.nix
@@ -56,14 +56,14 @@ let
 in
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "basicswap";
-  version = "0.19.1";
+  version = "0.19.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "basicswap";
     repo = "basicswap";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-oqBbS76ce7ab8A+BfW4nTQbIFWKLBi0bYWwIqk4Ynrg=";
+    hash = "sha256-4bXZ6TE2+dpSLS1DtaxrkwHnUyZ9CmRZXD7jLhF5M7U=";
   };
 
   postPatch = ''
