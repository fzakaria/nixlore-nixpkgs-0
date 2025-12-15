From: "Alex Epelde" <alex@epelde.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] footage: mark as broken on Darwin
Date: Mon, 15 Dec 2025 20:00:51 +0000
Message-ID: <471127.patch.f11980180cae@nixpkgs.nixlore.dev>
In-Reply-To: <471127@nixpkgs.nixlore.dev>
References: <471127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471127/commits/f11980180cae6cec2dfb114d033c69a507776632
X-GitHub-Login: alejo7797
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fo/footage/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/fo/footage/package.nix b/pkgs/by-name/fo/footage/package.nix
index cf8ef95163e7..2de02227d7bd 100644
--- a/pkgs/by-name/fo/footage/package.nix
+++ b/pkgs/by-name/fo/footage/package.nix
@@ -94,5 +94,6 @@ stdenv.mkDerivation rec {
     homepage = "https://gitlab.com/adhami3310/Footage";
     license = lib.licenses.gpl3Only;
     maintainers = with lib.maintainers; [ onny ];
+    broken = stdenv.hostPlatform.isDarwin;
   };
 }
