From: "Sergei Volkov" <taranarmo@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gemini-cli: remove taranarmo from maintainers
Date: Tue, 11 Aug 2026 09:00:09 +0000
Message-ID: <551415.patch.d804a421391a@nixpkgs.nixlore.dev>
In-Reply-To: <551415@nixpkgs.nixlore.dev>
References: <551415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551415/commits/d804a421391ad9fd34193724b7a64756f9ca8151
X-GitHub-Login: taranarmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ge/gemini-cli/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/ge/gemini-cli/package.nix b/pkgs/by-name/ge/gemini-cli/package.nix
index 66bcadeb21d1..42b3bb668fab 100644
--- a/pkgs/by-name/ge/gemini-cli/package.nix
+++ b/pkgs/by-name/ge/gemini-cli/package.nix
@@ -126,7 +126,6 @@ buildNpmPackage (finalAttrs: {
       brantes
       xiaoxiangmoe
       _4evy
-      taranarmo
       caverav
     ];
     platforms = lib.platforms.all;
