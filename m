From: "Grayson Tinker" <graysontinker@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gitbeaker-cli: add license
Date: Tue, 08 Sep 2026 18:40:47 +0000
Message-ID: <561368.patch.ed31318a1c84@nixpkgs.nixlore.dev>
In-Reply-To: <561368@nixpkgs.nixlore.dev>
References: <561368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561368/commits/ed31318a1c84dc27a3bb42c3d1697b3b8b9ab8d0
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/gitbeaker-cli/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/gi/gitbeaker-cli/package.nix b/pkgs/by-name/gi/gitbeaker-cli/package.nix
index 2fc7ec894a8d..bcf6c6ebefb8 100644
--- a/pkgs/by-name/gi/gitbeaker-cli/package.nix
+++ b/pkgs/by-name/gi/gitbeaker-cli/package.nix
@@ -99,5 +99,6 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://github.com/jdalrymple/gitbeaker";
     maintainers = [ ];
     mainProgram = "gitbeaker";
+    license = lib.licenses.mit;
   };
 })
