From: "magicquark" <198001825+magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] calculix-ccx: adopt
Date: Mon, 03 Aug 2026 05:05:15 +0000
Message-ID: <548677.patch.00ed5b456aa7@nixpkgs.nixlore.dev>
In-Reply-To: <548677@nixpkgs.nixlore.dev>
References: <548677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548677/commits/00ed5b456aa71771915c3e3e763a4d3ced267bed
X-GitHub-Login: magicquark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/calculix-ccx/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ca/calculix-ccx/package.nix b/pkgs/by-name/ca/calculix-ccx/package.nix
index 408b1e1ddc35..2726351b2a83 100644
--- a/pkgs/by-name/ca/calculix-ccx/package.nix
+++ b/pkgs/by-name/ca/calculix-ccx/package.nix
@@ -55,7 +55,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Three-dimensional structural finite element program";
     mainProgram = "ccx";
     license = lib.licenses.gpl2Plus;
-    maintainers = [ ];
+    maintainers = [ lib.maintainers.magicquark ];
     platforms = lib.platforms.unix;
   };
 })
