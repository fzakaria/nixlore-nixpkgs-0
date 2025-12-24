From: "BoneWalk3r" <thecrimsonknight1230@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bootdev-cli: 1.21.1 -> 1.22.0
Date: Wed, 24 Dec 2025 20:33:49 +0000
Message-ID: <473924.patch.975cf8e8e92b@nixpkgs.nixlore.dev>
In-Reply-To: <473924@nixpkgs.nixlore.dev>
References: <473924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473924/commits/975cf8e8e92b7f73f19b2bbde34aa2668cc1fa5a
X-GitHub-Login: BoneWalk3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bo/bootdev-cli/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/bo/bootdev-cli/package.nix b/pkgs/by-name/bo/bootdev-cli/package.nix
index 14179a18a3a4..ffe5f166fbad 100644
--- a/pkgs/by-name/bo/bootdev-cli/package.nix
+++ b/pkgs/by-name/bo/bootdev-cli/package.nix
@@ -11,13 +11,13 @@
 
 buildGoModule rec {
   pname = "bootdev-cli";
-  version = "1.21.1";
+  version = "1.22.0";
 
   src = fetchFromGitHub {
     owner = "bootdotdev";
     repo = "bootdev";
     tag = "v${version}";
-    hash = "sha256-1uPI//w8RVqwRO1sVkI3vtdXduyuFp8632CVyAjkaSA=";
+    hash = "sha256-Fk82JKD8zHRPBoliwnvQKqZNii7TiX13cKENXw5011E=";
   };
 
   vendorHash = "sha256-jhRoPXgfntDauInD+F7koCaJlX4XDj+jQSe/uEEYIMM=";
