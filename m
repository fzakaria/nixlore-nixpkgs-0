From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hk: 2.8.1 -> 2.11.1
Date: Fri, 06 Nov 2026 23:52:05 +0000
Message-ID: <584206.patch.f4a266b8b208@nixpkgs.nixlore.dev>
In-Reply-To: <584206@nixpkgs.nixlore.dev>
References: <584206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584206/commits/f4a266b8b208d08a35470b1aa43c09d6a13a8029
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hk/hk/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/hk/hk/package.nix b/pkgs/by-name/hk/hk/package.nix
index 8f672cc9a100..f2551b3da13b 100644
--- a/pkgs/by-name/hk/hk/package.nix
+++ b/pkgs/by-name/hk/hk/package.nix
@@ -19,7 +19,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "hk";
-  version = "2.8.1";
+  version = "2.11.1";
 
   __structuredAttrs = true;
 
@@ -27,10 +27,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "jdx";
     repo = "hk";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-LTF9bklF2bqqhTpgXQ/SSeZuoWALTOXXi3bmBvX0PHM=";
+    hash = "sha256-92RZr2ldltEziMAVbJkjkhZ8JjQkgwi4ArbnCfA/AcA=";
   };
 
-  cargoHash = "sha256-l7BJvy4jtJAoNIVFCLZnPxqA6W6lPAHhXbY4j9E3eNo=";
+  cargoHash = "sha256-CGZcs1aYCLpw3tPgf6rf4yt6G2XxivcQOYLtB1KSzCk=";
 
   nativeBuildInputs = [
     installShellFiles
