From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] protoc-gen-entgrpc: 0.6.0 -> 0.7.0
Date: Sat, 02 Aug 2025 13:12:41 +0000
Message-ID: <430372.patch.30a9a6f03256@nixpkgs.nixlore.dev>
In-Reply-To: <430372@nixpkgs.nixlore.dev>
References: <430372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430372/commits/30a9a6f032562fcc3816b4b67420e22db8da9dc3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/protoc-gen-entgrpc/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pr/protoc-gen-entgrpc/package.nix b/pkgs/by-name/pr/protoc-gen-entgrpc/package.nix
index f7eed9ab1c33..14d9cce6540a 100644
--- a/pkgs/by-name/pr/protoc-gen-entgrpc/package.nix
+++ b/pkgs/by-name/pr/protoc-gen-entgrpc/package.nix
@@ -6,16 +6,16 @@
 
 buildGoModule rec {
   pname = "protoc-gen-entgrpc";
-  version = "0.6.0";
+  version = "0.7.0";
 
   src = fetchFromGitHub {
     owner = "ent";
     repo = "contrib";
     rev = "v${version}";
-    sha256 = "sha256-8BQXjoVTasCReAc3XWBgeoYmL9zLj+uvf9TRKBYaAr4=";
+    sha256 = "sha256-kI+/qbWvOxcHKee7jEFBs5Bb+5MPGunAsB6d1j9fhp8=";
   };
 
-  vendorHash = "sha256-jdjcnDfEAP33oQSn5nqgFqE+uwKBXp3gJWTNiiH/6iw=";
+  vendorHash = "sha256-tOt6Uxo4Z2zJrTjyTPoqHGfUgxFmtB+xP+kB+S6ez84=";
 
   subPackages = [ "entproto/cmd/protoc-gen-entgrpc" ];
 
