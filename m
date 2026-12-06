From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] crewai: 1.15.45 -> 1.15.50
Date: Sun, 06 Dec 2026 18:12:29 +0000
Message-ID: <598400.patch.ecebe8af18a5@nixpkgs.nixlore.dev>
In-Reply-To: <598400@nixpkgs.nixlore.dev>
References: <598400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598400/commits/ecebe8af18a58d52c4a8d0b607556caca30ebdcc
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/crewai/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/crewai/default.nix b/pkgs/development/python-modules/crewai/default.nix
index 8d1f9a7a2b7e..759cd724795b 100644
--- a/pkgs/development/python-modules/crewai/default.nix
+++ b/pkgs/development/python-modules/crewai/default.nix
@@ -59,7 +59,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "crewai";
-  version = "1.15.45";
+  version = "1.15.50";
   pyproject = true;
 
   inherit (crewai-core) src;
