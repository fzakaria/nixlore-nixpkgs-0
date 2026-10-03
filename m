From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/radicle: remove unused arg
Date: Sat, 03 Oct 2026 15:46:16 +0000
Message-ID: <569876.patch.17714c949b11@nixpkgs.nixlore.dev>
In-Reply-To: <569876@nixpkgs.nixlore.dev>
References: <569876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569876/commits/17714c949b110f371b348f809312c2bdf9b154c9
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
 
