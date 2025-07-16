From: "Johan Thomsen" <write@ownrisk.dk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] nixos/cntlm: fix c/p mistake
Date: Wed, 16 Jul 2025 15:24:15 +0000
Message-ID: <425815.patch.c35dd7759a54@nixpkgs.nixlore.dev>
In-Reply-To: <425815@nixpkgs.nixlore.dev>
References: <425815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425815/commits/c35dd7759a5496d1853836c957714479a7f35d6b
X-GitHub-Login: johanot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/cntlm.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/cntlm.nix b/nixos/modules/services/networking/cntlm.nix
index 13a9bb7b04ec..b709af75f0b7 100644
--- a/nixos/modules/services/networking/cntlm.nix
+++ b/nixos/modules/services/networking/cntlm.nix
@@ -14,7 +14,7 @@ let
         ${cfg.configText}
       ''
     else
-      pkgs.writeText "lighttpd.conf" ''
+      pkgs.writeText "cntlm.conf" ''
         # Cntlm Authentication Proxy Configuration
         Username ${cfg.username}
         Domain ${cfg.domain}
