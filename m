From: "AlexAntonik" <antonikavv@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] exo: fix license
Date: Mon, 21 Sep 2026 10:24:18 +0000
Message-ID: <565489.patch.fe2449e7f6f5@nixpkgs.nixlore.dev>
In-Reply-To: <565489@nixpkgs.nixlore.dev>
References: <565489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565489/commits/fe2449e7f6f527c8e258f20977a615750f01bdd0
X-GitHub-Login: AlexAntonik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: AlexAntonik <antonikavv@gmail.com>
---
 pkgs/by-name/ex/exo/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ex/exo/package.nix b/pkgs/by-name/ex/exo/package.nix
index 099a702cbe1d..852ef7cd1ba6 100644
--- a/pkgs/by-name/ex/exo/package.nix
+++ b/pkgs/by-name/ex/exo/package.nix
@@ -228,7 +228,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
     description = "Run your own AI cluster at home with everyday devices";
     homepage = "https://github.com/exo-explore/exo";
     changelog = "https://github.com/exo-explore/exo/releases/tag/${finalAttrs.src.tag}";
-    license = lib.licenses.gpl3Only;
+    license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ GaetanLepage ];
     mainProgram = "exo";
     knownVulnerabilities = [
