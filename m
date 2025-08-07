From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gotify-server.ui: set FOO = BAR
Date: Thu, 07 Aug 2025 13:39:34 +0000
Message-ID: <431753.patch.0c315ad050a6@nixpkgs.nixlore.dev>
In-Reply-To: <431753@nixpkgs.nixlore.dev>
References: <431753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431753/commits/0c315ad050a6911213ef76a3b35f14d6ed813d7b
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/gotify-server/ui.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/go/gotify-server/ui.nix b/pkgs/by-name/go/gotify-server/ui.nix
index 432aeedafd60..a6b5bfc92324 100644
--- a/pkgs/by-name/go/gotify-server/ui.nix
+++ b/pkgs/by-name/go/gotify-server/ui.nix
@@ -26,6 +26,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   env.NODE_OPTIONS = "--openssl-legacy-provider";
+  env.FOO = "BAR";
 
   installPhase = ''
     runHook preInstall
