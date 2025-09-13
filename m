From: "Marie Ramlow" <me@nycode.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openh264: add lib.platforms.power to meta.platforms
Date: Sat, 13 Sep 2025 22:01:47 +0000
Message-ID: <442746.patch.8eabb15ef657@nixpkgs.nixlore.dev>
In-Reply-To: <442746@nixpkgs.nixlore.dev>
References: <442746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442746/commits/8eabb15ef65705a8e535b237e2553103e0fa6f3c
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openh264/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/op/openh264/package.nix b/pkgs/by-name/op/openh264/package.nix
index a703f5c18953..dd3c0893c854 100644
--- a/pkgs/by-name/op/openh264/package.nix
+++ b/pkgs/by-name/op/openh264/package.nix
@@ -67,6 +67,7 @@ stdenv.mkDerivation (finalAttrs: {
         ++ lib.platforms.aarch64
         ++ lib.platforms.loongarch64
         ++ lib.platforms.riscv64
+        ++ lib.platforms.power
       ) lib.platforms.unix;
   };
 })
