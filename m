From: "AlexAntonik" <antonikavv@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mov-cli: fix licensing
Date: Wed, 23 Sep 2026 12:14:48 +0000
Message-ID: <566167.patch.d7ff17f9e88a@nixpkgs.nixlore.dev>
In-Reply-To: <566167@nixpkgs.nixlore.dev>
References: <566167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566167/commits/d7ff17f9e88a3ce718b00bfc701f9239381518ba
X-GitHub-Login: AlexAntonik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: AlexAntonik <antonikavv@gmail.com>
---
 pkgs/by-name/mo/mov-cli/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/mo/mov-cli/package.nix b/pkgs/by-name/mo/mov-cli/package.nix
index 4460f24724e3..76ab75a12ab5 100644
--- a/pkgs/by-name/mo/mov-cli/package.nix
+++ b/pkgs/by-name/mo/mov-cli/package.nix
@@ -61,7 +61,7 @@ python3.pkgs.buildPythonPackage (finalAttrs: {
   meta = {
     homepage = "https://github.com/mov-cli/mov-cli";
     description = "Cli tool to browse and watch movies";
-    license = lib.licenses.gpl3Only;
+    license = lib.licenses.mit;
     mainProgram = "mov-cli";
     maintainers = with lib.maintainers; [ baitinq ];
   };
