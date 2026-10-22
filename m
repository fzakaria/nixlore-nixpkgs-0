From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] signaturepdf: 1.9.2 -> 1.11.0
Date: Thu, 22 Oct 2026 09:08:31 +0000
Message-ID: <577254.patch.8974d22639cc@nixpkgs.nixlore.dev>
In-Reply-To: <577254@nixpkgs.nixlore.dev>
References: <577254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577254/commits/8974d22639cc8392a38674f6c01898d841af4cfb
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/si/signaturepdf/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/si/signaturepdf/package.nix b/pkgs/by-name/si/signaturepdf/package.nix
index 1b61b17bf5f8..dbafcfd108ed 100644
--- a/pkgs/by-name/si/signaturepdf/package.nix
+++ b/pkgs/by-name/si/signaturepdf/package.nix
@@ -13,13 +13,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "signaturepdf";
-  version = "1.9.2";
+  version = "1.11.0";
 
   src = fetchFromGitHub {
     owner = "24eme";
     repo = "signaturepdf";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-hQPYS3SskakS+8S2gIjoXojDgIET20nz4ig9+VRv8TM=";
+    hash = "sha256-E29RyIlf1plZkjGcHoBK2KzBZKUo2uBAhBs2hnABN7k=";
   };
 
   nativeBuildInputs = [ makeWrapper ];
