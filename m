From: "chansuke" <moonset20@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] `cc-switch: use tag instead of rev in fetchFromGitHub`
Date: Sun, 28 Dec 2025 06:12:52 +0000
Message-ID: <474728.patch.8a38b2e9f92f@nixpkgs.nixlore.dev>
In-Reply-To: <474728@nixpkgs.nixlore.dev>
References: <474728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474728/commits/8a38b2e9f92f0b914eb39a21497581fd5af26acf
X-GitHub-Login: chansuke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cc/cc-switch/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/cc/cc-switch/package.nix b/pkgs/by-name/cc/cc-switch/package.nix
index fa3d89dc83ab..541286ea4114 100644
--- a/pkgs/by-name/cc/cc-switch/package.nix
+++ b/pkgs/by-name/cc/cc-switch/package.nix
@@ -27,7 +27,7 @@ let
   src = fetchFromGitHub {
     owner = "farion1231";
     repo = "cc-switch";
-    rev = "v${version}";
+    tag = "v${version}";
     hash = "sha256-+gHxOAumI/ZUukFNc9ks22bkqbOky6F7MYZzGwrXRRc=";
   };
 
