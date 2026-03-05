From: "Laurent Le Houerou" <laurent@lehouerou.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] waves: 0.1.41 -> 0.1.42
Date: Thu, 05 Mar 2026 19:21:54 +0000
Message-ID: <496973.patch.7b28dcbdbe13@nixpkgs.nixlore.dev>
In-Reply-To: <496973@nixpkgs.nixlore.dev>
References: <496973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496973/commits/7b28dcbdbe13db4a4bbdc8c0bbc83a0822d34b32
X-GitHub-Login: llehouerou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/llehouerou/waves/compare/v0.1.41...v0.1.42

Changelog: https://github.com/llehouerou/waves/releases/tag/v0.1.42
---
 pkgs/by-name/wa/waves/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/wa/waves/package.nix b/pkgs/by-name/wa/waves/package.nix
index 1e68e1a5d34a..2c2c5f308636 100644
--- a/pkgs/by-name/wa/waves/package.nix
+++ b/pkgs/by-name/wa/waves/package.nix
@@ -10,16 +10,16 @@
 }:
 buildGoModule (finalAttrs: {
   pname = "waves";
-  version = "0.1.41";
+  version = "0.1.42";
 
   src = fetchFromGitHub {
     owner = "llehouerou";
     repo = "waves";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-F3ZJSaL8e8TO2J0k3p33zrqMwurw6xIA+AuloNp3Zw0=";
+    hash = "sha256-UReEoPXVGwBpWs53Dk8iWn2el2+/9PMAJ5KW4M9FjnA=";
   };
 
-  vendorHash = "sha256-jUwA7KOHceuwSUMDzex8MHCBYvMPRkfkyk5THvXsF+M=";
+  vendorHash = "sha256-mUifSJ8IalfzqQHeDpFp0jbtZDr7OWPq16st9RJVu7U=";
 
   nativeBuildInputs = lib.optionals stdenv.hostPlatform.isLinux [ pkg-config ];
 
