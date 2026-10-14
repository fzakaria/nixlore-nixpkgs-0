From: "liberodark" <liberodark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jack-passthrough: add riscv64-linux support
Date: Wed, 14 Oct 2026 05:57:46 +0000
Message-ID: <573904.patch.8c7d220d191b@nixpkgs.nixlore.dev>
In-Reply-To: <573904@nixpkgs.nixlore.dev>
References: <573904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573904/commits/8c7d220d191b799b077f6c88950a953c4d571a63
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ja/jack-passthrough/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ja/jack-passthrough/package.nix b/pkgs/by-name/ja/jack-passthrough/package.nix
index 7d2eb2b30b0d..577226818d99 100644
--- a/pkgs/by-name/ja/jack-passthrough/package.nix
+++ b/pkgs/by-name/ja/jack-passthrough/package.nix
@@ -50,7 +50,7 @@ stdenv.mkDerivation {
       PowerUser64
       l1npengtul
     ];
-    platforms = [ "x86_64-linux" ];
+    platforms = lib.platforms.linux;
     mainProgram = "jack-passthru";
   };
 }
