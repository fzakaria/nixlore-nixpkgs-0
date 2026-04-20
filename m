From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] clac: 0.3.4 -> 0.3.5
Date: Mon, 20 Apr 2026 08:13:53 +0000
Message-ID: <511678.patch.26e2a894dcbe@nixpkgs.nixlore.dev>
In-Reply-To: <511678@nixpkgs.nixlore.dev>
References: <511678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511678/commits/26e2a894dcbe4e61811fe6548cdf07a047919cd2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/clac/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/cl/clac/package.nix b/pkgs/by-name/cl/clac/package.nix
index 3f0402b4edb6..bb87966b3398 100644
--- a/pkgs/by-name/cl/clac/package.nix
+++ b/pkgs/by-name/cl/clac/package.nix
@@ -7,13 +7,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "clac";
-  version = "0.3.4";
+  version = "0.3.5";
 
   src = fetchFromGitHub {
     owner = "soveran";
     repo = "clac";
     tag = finalAttrs.version;
-    hash = "sha256-DcW35jKIZQqkNa5Y6am2e5/TAEg3Fo2n+fHG3nOpNzM=";
+    hash = "sha256-o/KYsiQDRva2mercTz1dmdcuXWCv7x8fy4LvPgk9Qn4=";
   };
 
   makeFlags = [ "PREFIX=$(out)" ];
