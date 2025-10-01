From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hdf4: 4.3.0 -> 4.4.0
Date: Wed, 01 Oct 2025 03:43:01 +0000
Message-ID: <447633.patch.bf92699e178d@nixpkgs.nixlore.dev>
In-Reply-To: <447633@nixpkgs.nixlore.dev>
References: <447633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447633/commits/bf92699e178d5a2c4bc856d044378ebbb52bf06c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hd/hdf4/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/hd/hdf4/package.nix b/pkgs/by-name/hd/hdf4/package.nix
index 045a5b5092db..8ffccda2804f 100644
--- a/pkgs/by-name/hd/hdf4/package.nix
+++ b/pkgs/by-name/hd/hdf4/package.nix
@@ -19,13 +19,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "hdf";
-  version = "4.3.0";
+  version = "4.4.0";
 
   src = fetchFromGitHub {
     owner = "HDFGroup";
     repo = "hdf4";
     tag = "hdf${finalAttrs.version}";
-    hash = "sha256-Q2VKwkp/iroStrOnwHI8d/dtMWkMoJesBVBVChwNa30=";
+    hash = "sha256-ST561jYMVaZRuGOwS+dZcML785ns/2rOGT5sx/c5aJs=";
   };
 
   nativeBuildInputs = [
