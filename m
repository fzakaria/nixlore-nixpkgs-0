From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 30/30] Revert "xsimd: 13.2.0 -> 14.0.0"
Date: Thu, 18 Dec 2025 14:07:33 +0000
Message-ID: <472033.patch.0fee66f2211d@nixpkgs.nixlore.dev>
In-Reply-To: <472033@nixpkgs.nixlore.dev>
References: <472033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472033/commits/0fee66f2211d596aad78ece4f43acdabfa30a3de
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xs/xsimd/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/xs/xsimd/package.nix b/pkgs/by-name/xs/xsimd/package.nix
index 009cd74475a8..0a3cabfc2969 100644
--- a/pkgs/by-name/xs/xsimd/package.nix
+++ b/pkgs/by-name/xs/xsimd/package.nix
@@ -8,13 +8,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "xsimd";
-  version = "14.0.0";
+  version = "13.2.0";
 
   src = fetchFromGitHub {
     owner = "xtensor-stack";
     repo = "xsimd";
     tag = finalAttrs.version;
-    hash = "sha256-ijNoHb6xC+OHJbUB4j1PRsoHMzjrnOHVoDRe/nKguDo=";
+    hash = "sha256-L4ttJxP46uNwQAEUMoJ8rsc51Le2GeIGbT1kX7ZzcPA=";
   };
 
   patches = lib.optionals stdenv.hostPlatform.isDarwin [
