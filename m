From: "Nico Felbinger" <nico@felbinger.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tigervnc: set mainProgram
Date: Sat, 11 Apr 2026 16:26:24 +0000
Message-ID: <509023.patch.bbe2801b2902@nixpkgs.nixlore.dev>
In-Reply-To: <509023@nixpkgs.nixlore.dev>
References: <509023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509023/commits/bbe2801b29027d571fe153079b5ee5ef0e0b57c6
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ti/tigervnc/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ti/tigervnc/package.nix b/pkgs/by-name/ti/tigervnc/package.nix
index cebd3311ac44..8830f9d8ca01 100644
--- a/pkgs/by-name/ti/tigervnc/package.nix
+++ b/pkgs/by-name/ti/tigervnc/package.nix
@@ -222,5 +222,6 @@ stdenv.mkDerivation (finalAttrs: {
     broken = stdenv.hostPlatform.isDarwin;
     # Prevent a store collision.
     priority = 4;
+    mainProgram = "vncviewer";
   };
 })
