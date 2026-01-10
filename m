From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.scspell: fix license
Date: Sat, 10 Jan 2026 23:55:31 +0000
Message-ID: <478873.patch.00fc3430ee46@nixpkgs.nixlore.dev>
In-Reply-To: <478873@nixpkgs.nixlore.dev>
References: <478873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478873/commits/00fc3430ee4692d72e272404fed826fdadb07147
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/scspell/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/scspell/default.nix b/pkgs/development/python-modules/scspell/default.nix
index d5c540dd9c2e..ea3ec58f4694 100644
--- a/pkgs/development/python-modules/scspell/default.nix
+++ b/pkgs/development/python-modules/scspell/default.nix
@@ -35,7 +35,7 @@ buildPythonPackage {
   meta = {
     description = "Spell checker for source code";
     homepage = "https://github.com/myint/scspell";
-    license = lib.licenses.gpl2;
+    license = lib.licenses.gpl2Only;
     maintainers = with lib.maintainers; [ guelakais ];
     mainProgram = "scspell";
   };
