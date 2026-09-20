From: "Thomas" <thomas.erents@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xinetd: add meta.mainProgram
Date: Sun, 20 Sep 2026 21:34:53 +0000
Message-ID: <565352.patch.3a6eba949d46@nixpkgs.nixlore.dev>
In-Reply-To: <565352@nixpkgs.nixlore.dev>
References: <565352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565352/commits/3a6eba949d46b96a3d52e10f635fd8d353f97f15
X-GitHub-Login: thelolcoder2007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xi/xinetd/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/xi/xinetd/package.nix b/pkgs/by-name/xi/xinetd/package.nix
index 8dfcea649641..2ee32f6fa890 100644
--- a/pkgs/by-name/xi/xinetd/package.nix
+++ b/pkgs/by-name/xi/xinetd/package.nix
@@ -31,5 +31,6 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://github.com/openSUSE/xinetd";
     license = lib.licenses.xinetd;
     maintainers = with lib.maintainers; [ fgaz ];
+    mainProgram = "xinetd";
   };
 })
