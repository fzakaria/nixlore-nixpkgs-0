From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] luau: 0.734 -> 0.735
Date: Fri, 28 Aug 2026 02:57:57 +0000
Message-ID: <557233.patch.7422f24af562@nixpkgs.nixlore.dev>
In-Reply-To: <557233@nixpkgs.nixlore.dev>
References: <557233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557233/commits/7422f24af562537328ff52d7f8c4a00a32652bae
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lu/luau/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/lu/luau/package.nix b/pkgs/by-name/lu/luau/package.nix
index 64b877aeac0f..a43777628fda 100644
--- a/pkgs/by-name/lu/luau/package.nix
+++ b/pkgs/by-name/lu/luau/package.nix
@@ -9,13 +9,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "luau";
-  version = "0.734";
+  version = "0.735";
 
   src = fetchFromGitHub {
     owner = "luau-lang";
     repo = "luau";
     tag = finalAttrs.version;
-    hash = "sha256-s3UdKdMVc7PNKZpD+ZutC/+ux3UsGW7HSDjhbagTJgM=";
+    hash = "sha256-XSMqcpvhGx81r/SCLyZuni83SFGoEBa0d/ZhKnCdGMc=";
   };
 
   nativeBuildInputs = [ cmake ];
