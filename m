From: "Kieran Hannigan" <overyonderstudios@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] libretro.uzem: add kaistarkk as maintainer
Date: Sat, 28 Nov 2026 05:07:05 +0000
Message-ID: <594453.patch.1c4b0744daee@nixpkgs.nixlore.dev>
In-Reply-To: <594453@nixpkgs.nixlore.dev>
References: <594453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594453/commits/1c4b0744daee15366d96e38792a60eaf3a60f552
X-GitHub-Login: KaiStarkk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libretroPackages/cores/uzem.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/li/libretroPackages/cores/uzem.nix b/pkgs/by-name/li/libretroPackages/cores/uzem.nix
index c133c46280d1..402fe7986bcd 100644
--- a/pkgs/by-name/li/libretroPackages/cores/uzem.nix
+++ b/pkgs/by-name/li/libretroPackages/cores/uzem.nix
@@ -25,5 +25,6 @@ mkLibretroCore rec {
     description = "Uzebox emulator for Libretro";
     homepage = "https://github.com/libretro/libretro-uzem";
     license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ kaistarkk ];
   };
 }
