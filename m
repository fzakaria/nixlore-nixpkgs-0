From: "cinereal" <cinereal@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/42] amdgpu_top: install AppStream metainfo
Date: Wed, 14 Oct 2026 21:22:14 +0000
Message-ID: <574150.patch.28ccccb1c458@nixpkgs.nixlore.dev>
In-Reply-To: <574150@nixpkgs.nixlore.dev>
References: <574150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574150/commits/28ccccb1c458321d843d7d1c25f03ba11dd03565
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude:claude-opus-5-5
---
 pkgs/by-name/am/amdgpu_top/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/am/amdgpu_top/package.nix b/pkgs/by-name/am/amdgpu_top/package.nix
index 5764e00b78ed..c00e5fc60af5 100644
--- a/pkgs/by-name/am/amdgpu_top/package.nix
+++ b/pkgs/by-name/am/amdgpu_top/package.nix
@@ -42,6 +42,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   postInstall = ''
     install -D ./assets/amdgpu_top.desktop -t $out/share/applications/
     install -D ./assets/amdgpu_top-tui.desktop -t $out/share/applications/
+    install -Dm644 ./assets/io.github.umio_yasuno.amdgpu_top.metainfo.xml -t $out/share/metainfo
   '';
 
   postFixup = ''
