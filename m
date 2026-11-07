From: "Zirconium419122" <rasmus@liaskar.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fastchess: 1.8.2-alpha -> 1.8.3-alpha
Date: Sat, 07 Nov 2026 19:16:06 +0000
Message-ID: <584649.patch.59f32661cbbb@nixpkgs.nixlore.dev>
In-Reply-To: <584649@nixpkgs.nixlore.dev>
References: <584649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584649/commits/59f32661cbbb307bb85023910da35183ee977e4e
X-GitHub-Login: Zirconium419122
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fa/fastchess/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fa/fastchess/package.nix b/pkgs/by-name/fa/fastchess/package.nix
index a0f2d552d4b2..71fde55efe87 100644
--- a/pkgs/by-name/fa/fastchess/package.nix
+++ b/pkgs/by-name/fa/fastchess/package.nix
@@ -8,13 +8,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "fastchess";
-  version = "1.8.2-alpha";
+  version = "1.8.3-alpha";
 
   src = fetchFromGitHub {
     owner = "Disservin";
     repo = "fastchess";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-jeD29xc7xcNapvHKWw4deTCxyCNdpcnBY4/BGe3S8Zw=";
+    hash = "sha256-eFUda+N+3tCYdtNMBRn4+zF6KqiAm46FKc68IfRe/9g=";
   };
 
   nativeBuildInputs = [
