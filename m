From: "Steven Allen" <steven@stebalien.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] nixosTests.freetube: unmark as broken on aarch64
Date: Sat, 07 Mar 2026 04:52:10 +0000
Message-ID: <497449.patch.1b9006ab30d2@nixpkgs.nixlore.dev>
In-Reply-To: <497449@nixpkgs.nixlore.dev>
References: <497449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497449/commits/1b9006ab30d20f77ee72ff8f69b12efe2462e259
X-GitHub-Login: Stebalien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/freetube.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/nixos/tests/freetube.nix b/nixos/tests/freetube.nix
index 1d4b59a03102..ef3a845d2b6f 100644
--- a/nixos/tests/freetube.nix
+++ b/nixos/tests/freetube.nix
@@ -35,8 +35,6 @@ let
           "${name}" = machine;
         };
         meta.maintainers = with pkgs.lib.maintainers; [ kirillrdy ];
-        # time-out on ofborg
-        meta.broken = pkgs.stdenv.hostPlatform.isAarch64;
         enableOCR = true;
 
         testScript = ''
