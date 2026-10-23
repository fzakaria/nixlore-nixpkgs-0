From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] star-history: 1.0.33 -> 1.0.34
Date: Fri, 23 Oct 2026 08:41:07 +0000
Message-ID: <577713.patch.598bd18d0126@nixpkgs.nixlore.dev>
In-Reply-To: <577713@nixpkgs.nixlore.dev>
References: <577713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577713/commits/598bd18d0126768d376bf9ef4d4efba82a77eaf0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/star-history/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/st/star-history/package.nix b/pkgs/by-name/st/star-history/package.nix
index f02a9416ae34..c6324e24b2bb 100644
--- a/pkgs/by-name/st/star-history/package.nix
+++ b/pkgs/by-name/st/star-history/package.nix
@@ -8,14 +8,14 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "star-history";
-  version = "1.0.33";
+  version = "1.0.34";
 
   src = fetchCrate {
     inherit (finalAttrs) pname version;
-    hash = "sha256-pjUZApvjOUrX1ii07RmGI8rj8BkGHwQj2muQWPhG8k4=";
+    hash = "sha256-IySnZbB7eydt3xV0JzVPeiR/CkSYEZ0HGH7Kdmuq5rc=";
   };
 
-  cargoHash = "sha256-vSmXI/8LKu9o7O2NJChsK0Y+sy5n68/Y59tzeKJYu7c=";
+  cargoHash = "sha256-xvchzi95XCx5SIK2VYOIQFGGJ2pa2Q8RAKOAracqsuY=";
 
   nativeBuildInputs = [ pkg-config ];
 
