From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.flash-linear-attention: add teams.cuda to meta.teams
Date: Mon, 26 Oct 2026 20:41:10 +0000
Message-ID: <579386.patch.8138b979a644@nixpkgs.nixlore.dev>
In-Reply-To: <579386@nixpkgs.nixlore.dev>
References: <579386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579386/commits/8138b979a6449d8830f9668d791706b71f10e58b
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/flash-linear-attention/default.nix            | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/flash-linear-attention/default.nix b/pkgs/development/python-modules/flash-linear-attention/default.nix
index 0e753a938a45..cd9884d39816 100644
--- a/pkgs/development/python-modules/flash-linear-attention/default.nix
+++ b/pkgs/development/python-modules/flash-linear-attention/default.nix
@@ -97,5 +97,6 @@ buildPythonPackage (finalAttrs: {
     changelog = "https://github.com/fla-org/flash-linear-attention/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ BatteredBunny ];
+    teams = [ lib.teams.cuda ];
   };
 })
