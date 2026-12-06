From: "Nyan" <graphical.target@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] numworks-epsilon: add meta.mainProgram
Date: Sun, 06 Dec 2026 19:10:04 +0000
Message-ID: <598420.patch.fe748cc5a45c@nixpkgs.nixlore.dev>
In-Reply-To: <598420@nixpkgs.nixlore.dev>
References: <598420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598420/commits/fe748cc5a45c30bc52fd468325f2c77544f017a9
X-GitHub-Login: NyanCatForEver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nu/numworks-epsilon/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/nu/numworks-epsilon/package.nix b/pkgs/by-name/nu/numworks-epsilon/package.nix
index 956178faab33..da305f008028 100644
--- a/pkgs/by-name/nu/numworks-epsilon/package.nix
+++ b/pkgs/by-name/nu/numworks-epsilon/package.nix
@@ -95,5 +95,6 @@ stdenv.mkDerivation rec {
       nyan
     ];
     platforms = [ "x86_64-linux" ];
+    mainProgram = "epsilon";
   };
 }
