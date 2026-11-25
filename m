From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sngrep: 1.9.0 -> 1.10.0
Date: Wed, 25 Nov 2026 12:57:09 +0000
Message-ID: <593052.patch.837cfb1374fc@nixpkgs.nixlore.dev>
In-Reply-To: <593052@nixpkgs.nixlore.dev>
References: <593052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593052/commits/837cfb1374fcbbb162ed34480f3fa1cb4b3f6b8f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sn/sngrep/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sn/sngrep/package.nix b/pkgs/by-name/sn/sngrep/package.nix
index db161f3dec48..b83d69ee3395 100644
--- a/pkgs/by-name/sn/sngrep/package.nix
+++ b/pkgs/by-name/sn/sngrep/package.nix
@@ -14,13 +14,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "sngrep";
-  version = "1.9.0";
+  version = "1.10.0";
 
   src = fetchFromGitHub {
     owner = "irontec";
     repo = "sngrep";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-g+YHa69CJNndWqmtLSH6K0U1QOG5AQLxDPoApZXfhKE=";
+    hash = "sha256-gq/D3CyltuGhrKbG4JgxkyW3mXaggOBja5Kkq1VyFOI=";
   };
 
   nativeBuildInputs = [
