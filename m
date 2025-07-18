From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] slacky: allow building on all platforms
Date: Fri, 18 Jul 2025 16:51:09 +0000
Message-ID: <426438.patch.7a7c003dd869@nixpkgs.nixlore.dev>
In-Reply-To: <426438@nixpkgs.nixlore.dev>
References: <426438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426438/commits/7a7c003dd869abc74d00501671ce0c2975eef970
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sl/slacky/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/sl/slacky/package.nix b/pkgs/by-name/sl/slacky/package.nix
index 65bfa61b1ee0..5c4a670d3962 100644
--- a/pkgs/by-name/sl/slacky/package.nix
+++ b/pkgs/by-name/sl/slacky/package.nix
@@ -61,7 +61,7 @@ buildNpmPackage (finalAttrs: {
     changelog = "https://github.com/andirsun/Slacky/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ awwpotato ];
-    platforms = [ "aarch64-linux" ];
+    platforms = lib.platforms.all;
     mainProgram = "slacky";
   };
 })
