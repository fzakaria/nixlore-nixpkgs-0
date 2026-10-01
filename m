From: "Meow" <github@xela.codes>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pegasus-frontend: add maintainer
Date: Thu, 01 Oct 2026 23:24:14 +0000
Message-ID: <569225.patch.08bc14374d90@nixpkgs.nixlore.dev>
In-Reply-To: <569225@nixpkgs.nixlore.dev>
References: <569225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569225/commits/08bc14374d90ccb839ecb51e8b039d44a3e2b0d1
X-GitHub-Login: itzTheMeow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pe/pegasus-frontend/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/pe/pegasus-frontend/package.nix b/pkgs/by-name/pe/pegasus-frontend/package.nix
index c07f4d5deadf..6ae1aab300fa 100644
--- a/pkgs/by-name/pe/pegasus-frontend/package.nix
+++ b/pkgs/by-name/pe/pegasus-frontend/package.nix
@@ -53,6 +53,7 @@ stdenv.mkDerivation {
     maintainers = with lib.maintainers; [
       tengkuizdihar
       irgolic
+      xelacodes
     ];
     platforms = lib.platforms.linux;
   };
