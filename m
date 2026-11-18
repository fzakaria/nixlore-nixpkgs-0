From: =?utf-8?q?Juan_Pedro_Bol=C3=ADvar_Puente?= <raskolnikov@gnu.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] readline: 8.3p3 -> 8.3p6
Date: Wed, 18 Nov 2026 16:45:26 +0000
Message-ID: <589991.patch.a0af57cee1c8@nixpkgs.nixlore.dev>
In-Reply-To: <589991@nixpkgs.nixlore.dev>
References: <589991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589991/commits/a0af57cee1c8458225f8d27ef0ea7d473ac2eb80
X-GitHub-Login: arximboldi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Fable 5.2)
---
 pkgs/development/libraries/readline/readline-8.3-patches.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/libraries/readline/readline-8.3-patches.nix b/pkgs/development/libraries/readline/readline-8.3-patches.nix
index 54d5848238eb..c5086bb3eb29 100644
--- a/pkgs/development/libraries/readline/readline-8.3-patches.nix
+++ b/pkgs/development/libraries/readline/readline-8.3-patches.nix
@@ -4,4 +4,7 @@ patch: [
   (patch "001" "1pl4midx7kc56bw4ansrdpdjpanv1vmp0p6jghrrgrnv0qqs1w11")
   (patch "002" "0wklr6h8p2nafk57wzz038j58a1bkrk1mbxsgjzxxxm9dcwn8wz2")
   (patch "003" "0afvmkj17wm1af0yrcayzzhzhmkwkackjlmidrsgcf6f04vf3pkj")
+  (patch "004" "0x2s5x6rszzbcff14j30p111x0hspv1rwyv4ch4raddacr2rq60z")
+  (patch "005" "1ini8xia06iscx5cqd9hvz9m38vsikhvjkf7falnp7qw2szav0al")
+  (patch "006" "19618y66kdl44kdcqak78qp15qx1yndfmw0s2xp7k1w2c0d2dgaf")
 ]
