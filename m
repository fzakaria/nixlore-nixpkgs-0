From: "Jared Baur" <jaredbaur@fastmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] buildUBoot: add jmbaur as maintainer
Date: Sat, 16 Aug 2025 03:54:16 +0000
Message-ID: <434135.patch.7a5c18d28b6e@nixpkgs.nixlore.dev>
In-Reply-To: <434135@nixpkgs.nixlore.dev>
References: <434135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434135/commits/7a5c18d28b6efea04c605bb057ed0b003c7bc71a
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/uboot/build-uboot.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/misc/uboot/build-uboot.nix b/pkgs/misc/uboot/build-uboot.nix
index 7b10b4e589e3..06b1d36c0fc7 100644
--- a/pkgs/misc/uboot/build-uboot.nix
+++ b/pkgs/misc/uboot/build-uboot.nix
@@ -145,6 +145,7 @@ lib.extendMkDerivation {
         maintainers = with lib.maintainers; [
           dezgeg
           lopsided98
+          jmbaur
         ];
       }
       // (args.meta or { })
