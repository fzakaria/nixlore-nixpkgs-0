From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 076/100] nixos/radicle: add defelo as maintainer
Date: Wed, 25 Mar 2026 20:07:47 +0000
Message-ID: <503493.patch.8275f65eb71b@nixpkgs.nixlore.dev>
In-Reply-To: <503493@nixpkgs.nixlore.dev>
References: <503493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503493/commits/8275f65eb71b20d7b83574a8b94cf26ef10e9f52
X-GitHub-Login: hatch01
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
