From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/20] gruppled-black-lite-cursors: rev -> tag
Date: Wed, 05 Aug 2026 15:03:08 +0000
Message-ID: <549559.patch.29f4b3a158b6@nixpkgs.nixlore.dev>
In-Reply-To: <549559@nixpkgs.nixlore.dev>
References: <549559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549559/commits/29f4b3a158b67df972c203dda9e250bde103cdca
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gr/gruppled-black-lite-cursors/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/gr/gruppled-black-lite-cursors/package.nix b/pkgs/by-name/gr/gruppled-black-lite-cursors/package.nix
index bbac2df3d287..932118ab9ce8 100644
--- a/pkgs/by-name/gr/gruppled-black-lite-cursors/package.nix
+++ b/pkgs/by-name/gr/gruppled-black-lite-cursors/package.nix
@@ -17,7 +17,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   src = fetchFromGitHub {
     owner = "nim65s";
     repo = "gruppled-lite-cursors";
-    rev = "v${finalAttrs.version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-adCXYu8v6mFKXubVQb/RCZXS87//YgixQp20kMt7KT8=";
   };
 
