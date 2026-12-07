From: =?utf-8?q?=C4=B0lkecan_Bozdo=C4=9Fan?= <ilkecan@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] justbuild: enable strictDeps and __structuredAttrs
Date: Mon, 07 Dec 2026 13:48:59 +0000
Message-ID: <598771.patch.c863c0fd430b@nixpkgs.nixlore.dev>
In-Reply-To: <598771@nixpkgs.nixlore.dev>
References: <598771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598771/commits/c863c0fd430b805b0e8ceebf5090377a46d41fb2
X-GitHub-Login: ilkecan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ju/justbuild/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/ju/justbuild/package.nix b/pkgs/by-name/ju/justbuild/package.nix
index 9d12596f4ea4..c16377f206e2 100644
--- a/pkgs/by-name/ju/justbuild/package.nix
+++ b/pkgs/by-name/ju/justbuild/package.nix
@@ -55,6 +55,9 @@ stdenv.mkDerivation rec {
     hash = "sha256:1r33jj8yipxjgiarddcxr1yc5kmn98rwrjl9qxfx0fzn1bsg04q5";
   };
 
+  __structuredAttrs = true;
+  strictDeps = true;
+
   nativeBuildInputs = [
     # Tools for the bootstrap process
     jq
