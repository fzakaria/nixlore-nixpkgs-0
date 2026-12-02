From: "Ameer Taweel" <ameertaweel2002@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] upx: add ameer to maintainers
Date: Wed, 02 Dec 2026 23:15:45 +0000
Message-ID: <596846.patch.f56c27a383fb@nixpkgs.nixlore.dev>
In-Reply-To: <596846@nixpkgs.nixlore.dev>
References: <596846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596846/commits/f56c27a383fbe2930345d9e0aa4b1af209f5ffaa
X-GitHub-Login: ameertaweel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/up/upx/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/up/upx/package.nix b/pkgs/by-name/up/upx/package.nix
index 1c5522a42fba..640d7d3bb2b5 100644
--- a/pkgs/by-name/up/upx/package.nix
+++ b/pkgs/by-name/up/upx/package.nix
@@ -32,5 +32,6 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.gpl2Plus;
     platforms = lib.platforms.unix;
     mainProgram = "upx";
+    maintainers = [ lib.maintainers.ameer ];
   };
 })
