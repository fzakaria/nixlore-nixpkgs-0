From: "Justin Restivo" <justin@restivo.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zxing: fix fetchedMavenDeps hash
Date: Wed, 31 Dec 2025 14:55:07 +0000
Message-ID: <475625.patch.e68003fa5746@nixpkgs.nixlore.dev>
In-Reply-To: <475625@nixpkgs.nixlore.dev>
References: <475625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475625/commits/e68003fa5746f9a127bd6d89ee17655edd46d092
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

sha256-wVkWbhi5b/rZ0EF5zlQr2BMVOm5nZ1DhI6SGksZO5Vg= -> sha256-G21YIzAuc4LZhVqPmd2i/N42anUzmfqyciYR5XclzKk=
---
 pkgs/by-name/zx/zxing/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/zx/zxing/package.nix b/pkgs/by-name/zx/zxing/package.nix
index 3e961e814dc3..c283ee2b5bff 100644
--- a/pkgs/by-name/zx/zxing/package.nix
+++ b/pkgs/by-name/zx/zxing/package.nix
@@ -18,7 +18,7 @@ maven.buildMavenPackage rec {
     hash = "sha256-D+ZKfDa406RIaTRhH9yXxgP8EpGe0iQU9CqkOMC4UdE=";
   };
 
-  mvnHash = "sha256-wVkWbhi5b/rZ0EF5zlQr2BMVOm5nZ1DhI6SGksZO5Vg=";
+  mvnHash = "sha256-G21YIzAuc4LZhVqPmd2i/N42anUzmfqyciYR5XclzKk=";
 
   sourceRoot = "${src.name}/javase";
 
