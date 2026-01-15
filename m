From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/9] python3Packages.datalad: add sarahec as maintainer
Date: Thu, 15 Jan 2026 20:57:27 +0000
Message-ID: <480476.patch.625bb9303491@nixpkgs.nixlore.dev>
In-Reply-To: <480476@nixpkgs.nixlore.dev>
References: <480476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480476/commits/625bb9303491ab3d808e8ae96d1da03ccf378e3d
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/datalad/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/datalad/default.nix b/pkgs/development/python-modules/datalad/default.nix
index 4e84aaa75577..9870e79d2112 100644
--- a/pkgs/development/python-modules/datalad/default.nix
+++ b/pkgs/development/python-modules/datalad/default.nix
@@ -190,6 +190,7 @@ buildPythonPackage (finalAttrs: {
     maintainers = with lib.maintainers; [
       renesat
       malik
+      sarahec
     ];
   };
 })
