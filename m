From: "Jeffrey Allan" <195243343+jeff-oomu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] macdown-se: add jeff-oomu to maintainers
Date: Sun, 20 Sep 2026 18:00:25 +0000
Message-ID: <565297.patch.4f30767e82e4@nixpkgs.nixlore.dev>
In-Reply-To: <565297@nixpkgs.nixlore.dev>
References: <565297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565297/commits/4f30767e82e49323c8d457bb7d055c83ac0574a5
X-GitHub-Login: jeff-oomu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/macdown-se/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ma/macdown-se/package.nix b/pkgs/by-name/ma/macdown-se/package.nix
index adabe4437e1d..b8719b3c14b8 100644
--- a/pkgs/by-name/ma/macdown-se/package.nix
+++ b/pkgs/by-name/ma/macdown-se/package.nix
@@ -41,7 +41,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     homepage = "https://github.com/eldris-io/macdown-se";
     license = lib.licenses.mit;
     platforms = [ "aarch64-darwin" ];
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ jeff-oomu ];
     mainProgram = "macdown-se";
   };
 })
