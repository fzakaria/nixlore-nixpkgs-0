From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] vesta: limit platform support
Date: Sun, 20 Sep 2026 19:31:26 +0000
Message-ID: <565320.patch.04ddfae4a7ce@nixpkgs.nixlore.dev>
In-Reply-To: <565320@nixpkgs.nixlore.dev>
References: <565320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565320/commits/04ddfae4a7ce77f609d26d9e5025f5285abb0d75
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ve/vesta/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ve/vesta/package.nix b/pkgs/by-name/ve/vesta/package.nix
index b679c535b2f6..ad2f4a7ba074 100644
--- a/pkgs/by-name/ve/vesta/package.nix
+++ b/pkgs/by-name/ve/vesta/package.nix
@@ -35,5 +35,6 @@ buildGoModule (finalAttrs: {
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ fab ];
     mainProgram = "vesta";
+    platforms = [ "x86_64-linux" ];
   };
 })
