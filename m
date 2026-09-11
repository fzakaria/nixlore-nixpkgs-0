From: "Grayson Tinker" <graysontinker@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vapoursynth-editor-with-plugins: add license
Date: Fri, 11 Sep 2026 03:24:15 +0000
Message-ID: <562110.patch.09e6a88b828e@nixpkgs.nixlore.dev>
In-Reply-To: <562110@nixpkgs.nixlore.dev>
References: <562110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562110/commits/09e6a88b828ebbd59b2b4c60dbf07809a2b11a27
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/va/vapoursynth-editor/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/va/vapoursynth-editor/package.nix b/pkgs/by-name/va/vapoursynth-editor/package.nix
index 91e130373c43..48763eb91bde 100644
--- a/pkgs/by-name/va/vapoursynth-editor/package.nix
+++ b/pkgs/by-name/va/vapoursynth-editor/package.nix
@@ -89,6 +89,7 @@ let
         passthru = {
           withPlugins = plugins': withPlugins (plugins ++ plugins');
         };
+        meta.license = lib.licenses.mit; # License of wrapper itself
       }
       ''
         mkdir -p $out/bin
