From: "Dmitry Skibitsky" <dmitryskibitsky@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mago: 1.13.3 -> 1.16.0
Date: Fri, 27 Mar 2026 08:47:13 +0000
Message-ID: <503992.patch.3eecc1f44284@nixpkgs.nixlore.dev>
In-Reply-To: <503992@nixpkgs.nixlore.dev>
References: <503992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503992/commits/3eecc1f44284d204392a8c811dcb6083c52810de
X-GitHub-Login: DmitrySkibitsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/mago/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ma/mago/package.nix b/pkgs/by-name/ma/mago/package.nix
index 97cf36319596..822099e6bc1c 100644
--- a/pkgs/by-name/ma/mago/package.nix
+++ b/pkgs/by-name/ma/mago/package.nix
@@ -9,17 +9,17 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "mago";
-  version = "1.13.3";
+  version = "1.16.0";
 
   src = fetchFromGitHub {
     owner = "carthage-software";
     repo = "mago";
     tag = finalAttrs.version;
-    hash = "sha256-t1KowYGQgrsVroPUpUq8dZYPwVhGVImnzmbnUOlzPAY=";
+    hash = "sha256-MqAXfP94V2giE725NARP09FmIrLptHY2JZ2/sh1KjjI=";
     forceFetchGit = true; # Does not download all files otherwise
   };
 
-  cargoHash = "sha256-UIz+q9u8gKXP+ewp8uXew5/cAMWOr3VGWWLjV/fip9M=";
+  cargoHash = "sha256-KWNd0mH/w4LHyH+95u//0RP8ky0jQb5xnJTHF/z8nAo=";
 
   env = {
     # Get openssl-sys to use pkg-config
