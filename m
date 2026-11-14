From: "Tom Herbers" <mail@tomherbers.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fritzing: mark broken on darwin
Date: Sat, 14 Nov 2026 15:17:23 +0000
Message-ID: <588230.patch.3c11eb2555f0@nixpkgs.nixlore.dev>
In-Reply-To: <588230@nixpkgs.nixlore.dev>
References: <588230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588230/commits/3c11eb2555f08c003da19b35243e1c661a686e03
X-GitHub-Login: herbetom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fr/fritzing/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/fr/fritzing/package.nix b/pkgs/by-name/fr/fritzing/package.nix
index b59df94f3cfe..8ed20d76f33a 100644
--- a/pkgs/by-name/fr/fritzing/package.nix
+++ b/pkgs/by-name/fr/fritzing/package.nix
@@ -144,6 +144,7 @@ stdenv.mkDerivation {
       muscaln
     ];
     platforms = lib.platforms.unix;
+    broken = stdenv.hostPlatform.isDarwin;
     mainProgram = "Fritzing";
   };
 }
