From: "royce-c" <114127058+royce-c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/polkit: fix typo in description
Date: Tue, 27 Oct 2026 23:30:07 +0000
Message-ID: <579848.patch.ed7993cd54fb@nixpkgs.nixlore.dev>
In-Reply-To: <579848@nixpkgs.nixlore.dev>
References: <579848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579848/commits/ed7993cd54fbc0334c3b8f8bd0961b81ec53e459
X-GitHub-Login: royce-c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/security/polkit.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/security/polkit.nix b/nixos/modules/security/polkit.nix
index 841554ab5729..77b178c88666 100644
--- a/nixos/modules/security/polkit.nix
+++ b/nixos/modules/security/polkit.nix
@@ -40,7 +40,7 @@ in
       type = types.submodule {
         freeformType = iniFmt.type;
         options.Polkitd.ExpirationSeconds = lib.mkOption {
-          description = "Expiration timeout of authenticated sesssions.";
+          description = "Expiration timeout of authenticated sessions.";
           type = types.ints.positive;
           default = 300; # current polkit upstream default
         };
