From: "Eric Berquist" <eric.berquist@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] numsa: fix license
Date: Tue, 06 Oct 2026 03:50:49 +0000
Message-ID: <570740.patch.ee4efa66625c@nixpkgs.nixlore.dev>
In-Reply-To: <570740@nixpkgs.nixlore.dev>
References: <570740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570740/commits/ee4efa66625c1985fdeed3d9462727065caded6f
X-GitHub-Login: berquist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nu/numsa/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/nu/numsa/package.nix b/pkgs/by-name/nu/numsa/package.nix
index 336aef737d9f..ec4d236da168 100644
--- a/pkgs/by-name/nu/numsa/package.nix
+++ b/pkgs/by-name/nu/numsa/package.nix
@@ -96,7 +96,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Solvent accessible surface area calculation";
     homepage = "https://github.com/grimme-lab/numsa";
     changelog = "https://github.com/grimme-lab/numsa/releases/tag/${finalAttrs.src.tag}";
-    license = lib.licenses.gpl3Only;
+    license = lib.licenses.gpl3Plus;
     maintainers = with lib.maintainers; [ GaetanLepage ];
     platforms = lib.platforms.linux;
   };
