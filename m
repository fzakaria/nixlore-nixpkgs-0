From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haven: 1.0.6 -> 1.1.0
Date: Mon, 18 Aug 2025 21:51:42 +0000
Message-ID: <434844.patch.ec2de0cc223a@nixpkgs.nixlore.dev>
In-Reply-To: <434844@nixpkgs.nixlore.dev>
References: <434844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434844/commits/ec2de0cc223a631b51e70cd630dc817b9aa8241f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ha/haven/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ha/haven/package.nix b/pkgs/by-name/ha/haven/package.nix
index 316be3568367..36d58fdc3455 100644
--- a/pkgs/by-name/ha/haven/package.nix
+++ b/pkgs/by-name/ha/haven/package.nix
@@ -6,16 +6,16 @@
 
 buildGoModule rec {
   pname = "haven";
-  version = "1.0.6";
+  version = "1.1.0";
 
   src = fetchFromGitHub {
     owner = "bitvora";
     repo = "haven";
     tag = "v${version}";
-    hash = "sha256-ddOZydweF3wVH81Bm8LIuP2HHGrGooIDeAH/Ro5LKu4=";
+    hash = "sha256-2947XUAppZ3DLA5A4U6D/4O9pZQfCsPxjRn/4iHkrCg=";
   };
 
-  vendorHash = "sha256-JJ5kcTgjMB9d5JdMg2FiOOoAFeDhcEAsxWynd1aGNfs=";
+  vendorHash = "sha256-kcy18MDwb4pPwtJmHi7Riw9/+Rs47VrVIIXKbfnv1DI=";
 
   postInstall = ''
     mkdir -p $out/share/haven
