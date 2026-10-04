From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/radicle: remove unused arg
Date: Sun, 04 Oct 2026 20:47:52 +0000
Message-ID: <570280.patch.648df8999323@nixpkgs.nixlore.dev>
In-Reply-To: <570280@nixpkgs.nixlore.dev>
References: <570280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570280/commits/648df899932358bd4553784fa4ab3f789181bba8
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 17714c949b110f371b348f809312c2bdf9b154c9)
---
 nixos/modules/services/misc/radicle.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/nixos/modules/services/misc/radicle.nix b/nixos/modules/services/misc/radicle.nix
index 98bb371bc292..acd397d92e5c 100644
--- a/nixos/modules/services/misc/radicle.nix
+++ b/nixos/modules/services/misc/radicle.nix
@@ -2,7 +2,6 @@
   config,
   lib,
   pkgs,
-  utils,
   ...
 }:
 
