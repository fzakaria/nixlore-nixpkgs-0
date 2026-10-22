From: "EnovaMaker" <enovamaker@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cryptopp: add enovamaker as maintainer
Date: Thu, 22 Oct 2026 12:01:34 +0000
Message-ID: <577334.patch.2ba97a4b4e05@nixpkgs.nixlore.dev>
In-Reply-To: <577334@nixpkgs.nixlore.dev>
References: <577334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577334/commits/2ba97a4b4e0512f28ce7556ce072ec780e08cb22
X-GitHub-Login: EnovaMaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cryptopp has maintainers = [ ] on master. I'm adopting it.

Assisted-by: Claude Code (Claude Sonnet 5.5)
---
 pkgs/by-name/cr/cryptopp/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/cr/cryptopp/package.nix b/pkgs/by-name/cr/cryptopp/package.nix
index 1f8c01294b8e..476c756e8308 100644
--- a/pkgs/by-name/cr/cryptopp/package.nix
+++ b/pkgs/by-name/cr/cryptopp/package.nix
@@ -67,6 +67,6 @@ stdenv.mkDerivation rec {
       publicDomain
     ];
     platforms = lib.platforms.all;
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ enovamaker ];
   };
 }
