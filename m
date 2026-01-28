From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] reqable: fix formatting
Date: Wed, 28 Jan 2026 17:20:53 +0000
Message-ID: <484793.patch.477c1d80fc7a@nixpkgs.nixlore.dev>
In-Reply-To: <484793@nixpkgs.nixlore.dev>
References: <484793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484793/commits/477c1d80fc7a1110b4ca019c8d568d2b7ed5d2b0
X-GitHub-Login: FerranAD
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/reqable/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/re/reqable/package.nix b/pkgs/by-name/re/reqable/package.nix
index eacced666f2a..ab612c501383 100644
--- a/pkgs/by-name/re/reqable/package.nix
+++ b/pkgs/by-name/re/reqable/package.nix
@@ -76,8 +76,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   preFixup = ''
     makeWrapper $out/share/reqable/reqable $out/bin/reqable \
-     --prefix LD_LIBRARY_PATH : $out/share/reqable/lib \
-     ''${gappsWrapperArgs[@]}
+      --prefix LD_LIBRARY_PATH : $out/share/reqable/lib \
+      ''${gappsWrapperArgs[@]}
   '';
 
   passthru.updateScript = nix-update-script { };
