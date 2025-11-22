From: "Ivan Kovalev" <ivan4kovalev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] cloudflare-ddns: add maintainer to the package
Date: Sat, 22 Nov 2025 11:49:03 +0000
Message-ID: <463976.patch.47f5effcde15@nixpkgs.nixlore.dev>
In-Reply-To: <463976@nixpkgs.nixlore.dev>
References: <463976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463976/commits/47f5effcde15aa20400e171ae00818ece04eed4e
X-GitHub-Login: shokerplz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/cloudflare-ddns/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/cl/cloudflare-ddns/package.nix b/pkgs/by-name/cl/cloudflare-ddns/package.nix
index 618ee55a3164..01ad2288c1cf 100644
--- a/pkgs/by-name/cl/cloudflare-ddns/package.nix
+++ b/pkgs/by-name/cl/cloudflare-ddns/package.nix
@@ -29,7 +29,7 @@ buildGoModule (finalAttrs: {
     homepage = "https://github.com/favonia/cloudflare-ddns";
     mainProgram = "ddns";
     license = licenses.asl20;
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ shokerplz ];
     platforms = platforms.unix ++ platforms.darwin;
   };
 })
