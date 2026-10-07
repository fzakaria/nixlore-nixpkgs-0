From: "Jakub" <112001303+taktojakuba@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] tincan: enable structured attributes
Date: Wed, 07 Oct 2026 16:08:20 +0000
Message-ID: <571391.patch.300ca5acfaaf@nixpkgs.nixlore.dev>
In-Reply-To: <571391@nixpkgs.nixlore.dev>
References: <571391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571391/commits/300ca5acfaaf26bf3dc722195a06d3017e01c5ac
X-GitHub-Login: taktojakuba
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ti/tincan/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ti/tincan/package.nix b/pkgs/by-name/ti/tincan/package.nix
index 21f712bdb2f6..2d2c5ad6067d 100644
--- a/pkgs/by-name/ti/tincan/package.nix
+++ b/pkgs/by-name/ti/tincan/package.nix
@@ -12,6 +12,7 @@
 rustPlatform.buildRustPackage {
   pname = "tincan";
   version = "0.3.3";
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "bilalyazicioglu";
