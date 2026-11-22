From: "Yifei Sun" <ysun@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] stump: add stepbrobd to maintainers
Date: Sun, 22 Nov 2026 15:37:18 +0000
Message-ID: <591767.patch.82b672784504@nixpkgs.nixlore.dev>
In-Reply-To: <591767@nixpkgs.nixlore.dev>
References: <591767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591767/commits/82b672784504034535ec662176e8e3ac25a99396
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/stump/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/st/stump/package.nix b/pkgs/by-name/st/stump/package.nix
index 393b223b271f..038e52763e94 100644
--- a/pkgs/by-name/st/stump/package.nix
+++ b/pkgs/by-name/st/stump/package.nix
@@ -123,6 +123,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     mainProgram = "stump_server";
     maintainers = with lib.maintainers; [
       jvanbruegge
+      stepbrobd
       tr3foil
     ];
   };
