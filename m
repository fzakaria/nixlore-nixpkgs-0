From: "Timo Gottszky" <timogottszky+git@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python3Packages.scp: add changelog
Date: Wed, 03 Jun 2026 07:58:24 +0000
Message-ID: <527468.patch.14bac941e64f@nixpkgs.nixlore.dev>
In-Reply-To: <527468@nixpkgs.nixlore.dev>
References: <527468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527468/commits/14bac941e64f0ccfade9a68bbcb451456c62c8b6
X-GitHub-Login: Ambossmann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/scp/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/scp/default.nix b/pkgs/development/python-modules/scp/default.nix
index 0ec727e4b180..6de1d6d0fbcc 100644
--- a/pkgs/development/python-modules/scp/default.nix
+++ b/pkgs/development/python-modules/scp/default.nix
@@ -33,6 +33,7 @@ buildPythonPackage (finalAttrs: {
   meta = {
     homepage = "https://github.com/jbardin/scp.py";
     description = "SCP module for paramiko";
+    changelog = "https://github.com/jbardin/scp.py/blob/v${finalAttrs.version}/CHANGELOG.md";
     license = lib.licenses.lgpl21Only;
     maintainers = with lib.maintainers; [ xnaveira ];
   };
