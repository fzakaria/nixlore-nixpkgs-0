From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] python3Packages.appthreat-vulnerability-db: add ngi team
Date: Sun, 22 Nov 2026 09:45:27 +0000
Message-ID: <591673.patch.fbe9157238ae@nixpkgs.nixlore.dev>
In-Reply-To: <591673@nixpkgs.nixlore.dev>
References: <591673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591673/commits/fbe9157238ae277c3b70664507e49db7b6eb6e59
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
---
 .../python-modules/appthreat-vulnerability-db/default.nix        | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/appthreat-vulnerability-db/default.nix b/pkgs/development/python-modules/appthreat-vulnerability-db/default.nix
index 4bed8f193f55..f10145a767f4 100644
--- a/pkgs/development/python-modules/appthreat-vulnerability-db/default.nix
+++ b/pkgs/development/python-modules/appthreat-vulnerability-db/default.nix
@@ -89,6 +89,7 @@ buildPythonPackage (finalAttrs: {
     changelog = "https://github.com/AppThreat/vulnerability-db/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ fab ];
+    teams = [ lib.teams.ngi ];
     mainProgram = "vdb";
   };
 })
