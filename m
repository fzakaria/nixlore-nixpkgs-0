From: "Hannes Leutloff" <hannes.leutloff@yeldirium.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] argbash: set meta.mainProgram
Date: Fri, 17 Oct 2025 13:01:03 +0000
Message-ID: <452922.patch.03413f2c2232@nixpkgs.nixlore.dev>
In-Reply-To: <452922@nixpkgs.nixlore.dev>
References: <452922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452922/commits/03413f2c223213bd35fddd72a08e6bf339fcae39
X-GitHub-Login: yeldiRium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ar/argbash/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ar/argbash/package.nix b/pkgs/by-name/ar/argbash/package.nix
index 1d8bcc797194..4a4eb2ec8b69 100644
--- a/pkgs/by-name/ar/argbash/package.nix
+++ b/pkgs/by-name/ar/argbash/package.nix
@@ -48,5 +48,6 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.bsd3;
     maintainers = [ ];
     platforms = lib.platforms.all;
+    mainProgram = "argbash";
   };
 })
