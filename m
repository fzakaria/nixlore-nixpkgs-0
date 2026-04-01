From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 036/100] nixos/radicle: add defelo as maintainer
Date: Wed, 01 Apr 2026 06:03:37 +0000
Message-ID: <505563.patch.8275f65eb71b@nixpkgs.nixlore.dev>
In-Reply-To: <505563@nixpkgs.nixlore.dev>
References: <505563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505563/commits/8275f65eb71b20d7b83574a8b94cf26ef10e9f52
X-GitHub-Login: jdorel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 64fb8b8c88c0ef5700fa62de8ee18bf4325bd80e)
---
 nixos/modules/services/misc/radicle.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/misc/radicle.nix b/nixos/modules/services/misc/radicle.nix
index 37b59003fdd4..09a3df6245d7 100644
--- a/nixos/modules/services/misc/radicle.nix
+++ b/nixos/modules/services/misc/radicle.nix
@@ -407,6 +407,7 @@ in
   );
 
   meta.maintainers = with lib.maintainers; [
+    defelo
     julm
     lorenzleutgeb
   ];
