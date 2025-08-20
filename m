From: "rnhmjoj" <rnhmjoj@inventati.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] magnetico: 0.12.1 -> 0.13.0
Date: Wed, 20 Aug 2025 06:31:39 +0000
Message-ID: <435190.patch.b9b5563e11d1@nixpkgs.nixlore.dev>
In-Reply-To: <435190@nixpkgs.nixlore.dev>
References: <435190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435190/commits/b9b5563e11d1a1c40735eb6d02e4039425f8f2b8
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/magnetico/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ma/magnetico/package.nix b/pkgs/by-name/ma/magnetico/package.nix
index a002f229c57a..f3106dd91a3d 100644
--- a/pkgs/by-name/ma/magnetico/package.nix
+++ b/pkgs/by-name/ma/magnetico/package.nix
@@ -9,17 +9,17 @@
 
 buildGoModule rec {
   pname = "magnetico";
-  version = "0.12.1";
+  version = "0.13.0";
 
   src = fetchFromGitea {
     domain = "maxwell.eurofusion.eu/git";
     owner = "rnhmjoj";
     repo = "magnetico";
     rev = "v${version}";
-    hash = "sha256-cO5TVtQ1jdW1YkFtj35kmRfJG46/lXjXyz870NCPT0g=";
+    hash = "sha256-TqzsgUSPIBQT+k+ZrJPkF7uIt8o018ZN5p8nHom8cXM=";
   };
 
-  vendorHash = "sha256-jIVMQtPCq9RYaYsH4LSZJFspH6TpCbgzHN0GX8cM/CI=";
+  vendorHash = "sha256-ZUtmQib6BD7P07ALYXKp/JAQodYnQCuvWZnWl9888Mg=";
 
   buildInputs = [ sqlite ];
 
