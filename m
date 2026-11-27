From: "Uluc Sengil" <uluc.sengil@helsing.ai>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/11] ngn-k: mark available unix
Date: Fri, 27 Nov 2026 17:33:26 +0000
Message-ID: <594272.patch.e3d69b75bbd3@nixpkgs.nixlore.dev>
In-Reply-To: <594272@nixpkgs.nixlore.dev>
References: <594272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594272/commits/e3d69b75bbd3a2855c3945859b63200ff8913f2c
X-GitHub-Login: MaxCan-Code
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

suggested in review of #567092
---
 pkgs/by-name/ng/ngn-k/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ng/ngn-k/package.nix b/pkgs/by-name/ng/ngn-k/package.nix
index bcbba7e88c61..e495ae87de58 100644
--- a/pkgs/by-name/ng/ngn-k/package.nix
+++ b/pkgs/by-name/ng/ngn-k/package.nix
@@ -96,6 +96,6 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.agpl3Only;
     mainProgram = "k";
     maintainers = [ lib.maintainers.sternenseemann ];
-    platforms = lib.platforms.linux ++ lib.platforms.freebsd;
+    platforms = lib.platforms.unix;
   };
 })
