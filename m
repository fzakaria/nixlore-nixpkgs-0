From: "Roman Maksimovich" <r.a.maksimovich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] changed hash to correct one
Date: Sun, 24 Aug 2025 01:29:00 +0000
Message-ID: <436327.patch.c3c54185ce85@nixpkgs.nixlore.dev>
In-Reply-To: <436327@nixpkgs.nixlore.dev>
References: <436327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436327/commits/c3c54185ce85753b1190c62c73ea7ec4ab7dcc5c
X-GitHub-Login: thornoar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ps/pshash/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ps/pshash/package.nix b/pkgs/by-name/ps/pshash/package.nix
index 34529b850165..95abcae42bf8 100644
--- a/pkgs/by-name/ps/pshash/package.nix
+++ b/pkgs/by-name/ps/pshash/package.nix
@@ -10,7 +10,7 @@ haskellPackages.mkDerivation rec {
     owner = "thornoar";
     repo = "pshash";
     tag = "v${version}";
-    hash = "sha256-Fqf5qg8TbtVxamXHzDMWJs52dRLhT09eakK71opDR/4=";
+    hash = "sha256-TnMXT0sgUkHCbZ2YgDmSgOg8A2DKk/LyKK2XXwabrYc=";
   };
 
   postPatch = ''
