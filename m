From: "Givi" <gvtsvariani@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] sd: add givikuna as maintainer
Date: Fri, 06 Nov 2026 09:37:22 +0000
Message-ID: <583945.patch.d12e49bf980c@nixpkgs.nixlore.dev>
In-Reply-To: <583945@nixpkgs.nixlore.dev>
References: <583945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583945/commits/d12e49bf980c81bd62b8daeaf35ccafcf48af906
X-GitHub-Login: givikuna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sd/sd/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/sd/sd/package.nix b/pkgs/by-name/sd/sd/package.nix
index e81eb4a00c00..1fb3f2349080 100644
--- a/pkgs/by-name/sd/sd/package.nix
+++ b/pkgs/by-name/sd/sd/package.nix
@@ -38,6 +38,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [
       amar1729
+      givikuna
     ];
   };
 })
