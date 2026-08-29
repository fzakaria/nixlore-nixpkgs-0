From: "Hythera" <87016780+Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/11] keypunch: 6.3 -> 7.0
Date: Sat, 29 Aug 2026 16:22:14 +0000
Message-ID: <557740.patch.f6112c103029@nixpkgs.nixlore.dev>
In-Reply-To: <557740@nixpkgs.nixlore.dev>
References: <557740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557740/commits/f6112c103029bc338862ea45aa6221f9b1e63960
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

changelog: https://github.com/bragefuglseth/keypunch/releases/tag/v7.0

diff: https://github.com/bragefuglseth/keypunch/compare/v6.3...v7.0
---
 pkgs/by-name/ke/keypunch/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ke/keypunch/package.nix b/pkgs/by-name/ke/keypunch/package.nix
index a48a50461598..79037a250f39 100644
--- a/pkgs/by-name/ke/keypunch/package.nix
+++ b/pkgs/by-name/ke/keypunch/package.nix
@@ -19,13 +19,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "keypunch";
-  version = "6.3";
+  version = "7.0";
 
   src = fetchFromGitHub {
     owner = "bragefuglseth";
     repo = "keypunch";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-NjPC7WbzOk0tDjM8la+TKGy+U2NNT2kwcrSkaG7TylQ=";
+    hash = "sha256-I6nHobhQqcUdfTXDP9oIx+0BJz/VKaQb/OD77VQsWek=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
