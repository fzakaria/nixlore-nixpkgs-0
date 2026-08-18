From: "Jeremy Baxter" <jeremy@baxters.nz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] tilix: remove jtbx from maintainers
Date: Tue, 18 Aug 2026 22:25:16 +0000
Message-ID: <554092.patch.112ab98ce64c@nixpkgs.nixlore.dev>
In-Reply-To: <554092@nixpkgs.nixlore.dev>
References: <554092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554092/commits/112ab98ce64c4210fe312d7dcc2d4433a549ed4e
X-GitHub-Login: jtbx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ti/tilix/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/ti/tilix/package.nix b/pkgs/by-name/ti/tilix/package.nix
index d6062973e4a4..cdae778f4279 100644
--- a/pkgs/by-name/ti/tilix/package.nix
+++ b/pkgs/by-name/ti/tilix/package.nix
@@ -73,7 +73,6 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.mpl20;
     maintainers = with lib.maintainers; [
       midchildan
-      jtbx
     ];
     platforms = lib.platforms.linux;
     mainProgram = "tilix";
