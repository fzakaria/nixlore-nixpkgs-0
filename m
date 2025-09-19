From: "Jost Alemann" <jost_alemann@me.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] btop: 1.4.4 -> 1.4.5
Date: Fri, 19 Sep 2025 21:10:26 +0000
Message-ID: <444441.patch.a9e48feca6fa@nixpkgs.nixlore.dev>
In-Reply-To: <444441@nixpkgs.nixlore.dev>
References: <444441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444441/commits/a9e48feca6fa4b80f206f3c65ba1fb52741564fa
X-GitHub-Login: ddogfoodd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/aristocratos/btop/releases/tag/v1.4.5
Diff: https://github.com/aristocratos/btop/compare/v1.4.4...v1.4.5
---
 pkgs/by-name/bt/btop/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/bt/btop/package.nix b/pkgs/by-name/bt/btop/package.nix
index 041fc92998af..066c7b2535fb 100644
--- a/pkgs/by-name/bt/btop/package.nix
+++ b/pkgs/by-name/bt/btop/package.nix
@@ -15,13 +15,13 @@
 
 stdenv.mkDerivation rec {
   pname = "btop";
-  version = "1.4.4";
+  version = "1.4.5";
 
   src = fetchFromGitHub {
     owner = "aristocratos";
     repo = "btop";
     rev = "v${version}";
-    hash = "sha256-4H9UjewJ7UFQtTQYwvHZL3ecPiChpfT6LEZwbdBCIa0=";
+    hash = "sha256-ZLT+Hc1rvBFyhey+imbgGzSH/QaVxIh/jvDKVSmDrA0=";
   };
 
   nativeBuildInputs = [
