From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] c-blosc2: 2.22.0 -> 2.23.1
Date: Thu, 29 Jan 2026 21:12:14 +0000
Message-ID: <485138.patch.b13b75c8f94d@nixpkgs.nixlore.dev>
In-Reply-To: <485138@nixpkgs.nixlore.dev>
References: <485138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485138/commits/b13b75c8f94de7a9a76e6b763c58a5a38c72d8c4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/c-/c-blosc2/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/c-/c-blosc2/package.nix b/pkgs/by-name/c-/c-blosc2/package.nix
index 71c9e37e8b17..70671f1509ac 100644
--- a/pkgs/by-name/c-/c-blosc2/package.nix
+++ b/pkgs/by-name/c-/c-blosc2/package.nix
@@ -14,13 +14,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "c-blosc2";
-  version = "2.22.0";
+  version = "2.23.1";
 
   src = fetchFromGitHub {
     owner = "Blosc";
     repo = "c-blosc2";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-0eB+8zSlKCuHK1J2HlBUmWEJumAXSV2xnYMvnFud75A=";
+    sha256 = "sha256-iyEB1Hnvo42tMHyB4pDfXru5doFwNiFuxq21Tr3zLIg=";
   };
 
   # https://github.com/NixOS/nixpkgs/issues/144170
