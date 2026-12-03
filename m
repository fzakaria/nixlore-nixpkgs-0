From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] unordered_dense: 5.3.3 -> 5.4.0
Date: Thu, 03 Dec 2026 16:31:55 +0000
Message-ID: <597107.patch.7f43fa34bef9@nixpkgs.nixlore.dev>
In-Reply-To: <597107@nixpkgs.nixlore.dev>
References: <597107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597107/commits/7f43fa34bef9673b892372c555a5360f8ae848d3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/un/unordered_dense/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/un/unordered_dense/package.nix b/pkgs/by-name/un/unordered_dense/package.nix
index ba5815cd2d1b..d30a3415a7c3 100644
--- a/pkgs/by-name/un/unordered_dense/package.nix
+++ b/pkgs/by-name/un/unordered_dense/package.nix
@@ -6,13 +6,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "unordered_dense";
-  version = "5.3.3";
+  version = "5.4.0";
 
   src = fetchFromGitHub {
     owner = "martinus";
     repo = "unordered_dense";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-2TLN+HXUmqbBlNhvCpdeU4XdWjoz0++A5WjwVCTKZc4=";
+    hash = "sha256-5RIEFmwR0U87/zavnR6LpGn8aUGMBfrk1BIl0IGC9rk=";
   };
 
   nativeBuildInputs = [ cmake ];
