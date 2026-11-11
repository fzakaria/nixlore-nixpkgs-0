From: "Niklas Korz" <niklas@niklaskorz.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 036/100] boringssl: add meta.platforms
Date: Wed, 11 Nov 2026 09:15:15 +0000
Message-ID: <586630.patch.a728b87fafd7@nixpkgs.nixlore.dev>
In-Reply-To: <586630@nixpkgs.nixlore.dev>
References: <586630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586630/commits/a728b87fafd7e8fb33af7a06c7f98503e506700c
X-GitHub-Login: Peronia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 304f530cfb9ddf8e62db20426f8ee44c76db7fc2)
---
 pkgs/by-name/bo/boringssl/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/bo/boringssl/package.nix b/pkgs/by-name/bo/boringssl/package.nix
index d2445ffdd9a7..ba114ef9c3c1 100644
--- a/pkgs/by-name/bo/boringssl/package.nix
+++ b/pkgs/by-name/bo/boringssl/package.nix
@@ -83,5 +83,6 @@ stdenv.mkDerivation (finalAttrs: {
       mit
       bsd3
     ];
+    platforms = lib.platforms.all;
   };
 })
