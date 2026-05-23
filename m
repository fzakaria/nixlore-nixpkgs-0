From: "shouya" <526598+shouya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] brscan5: fix typo
Date: Sat, 23 May 2026 08:13:46 +0000
Message-ID: <523273.patch.8e48ed193d5f@nixpkgs.nixlore.dev>
In-Reply-To: <523273@nixpkgs.nixlore.dev>
References: <523273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523273/commits/8e48ed193d5fba1ea13803880b07e806daa4f0d9
X-GitHub-Login: shouya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/br/brscan5/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/br/brscan5/package.nix b/pkgs/by-name/br/brscan5/package.nix
index 688d12caa454..67fc343b3148 100644
--- a/pkgs/by-name/br/brscan5/package.nix
+++ b/pkgs/by-name/br/brscan5/package.nix
@@ -109,7 +109,7 @@ stdenv.mkDerivation rec {
     makeWrapper \
       "$out/$PATH_TO_BRSCAN5/brsaneconfig5" \
       "$out/bin/brsaneconfig5" \
-      --suffix-each NIX_REDIRECT ":" "/etc/opt/brother/scanner/brscan5=$out/opt/brother/scanner/brscan5 /opt/brother/scanner/brscan5=$out/opt/brother/scanner/brscan5" \
+      --suffix-each NIX_REDIRECTS ":" "/etc/opt/brother/scanner/brscan5=$out/opt/brother/scanner/brscan5 /opt/brother/scanner/brscan5=$out/opt/brother/scanner/brscan5" \
       --set LD_PRELOAD ${libredirect}/lib/libredirect.so
 
     mkdir -p $out/etc/sane.d/dll.d
