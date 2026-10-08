From: "whoomee" <git@miglix.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] _7zz: specify meta.identifiers.cpeParts
Date: Thu, 08 Oct 2026 22:04:11 +0000
Message-ID: <571892.patch.1265e6344032@nixpkgs.nixlore.dev>
In-Reply-To: <571892@nixpkgs.nixlore.dev>
References: <571892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571892/commits/1265e634403286955aca0fc2ac0ca01c6645f20e
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 686f5a39429dfb590438297995a215a6399ca567)
---
 pkgs/by-name/_7/_7zz/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/_7/_7zz/package.nix b/pkgs/by-name/_7/_7zz/package.nix
index d87e49c67388..5b8bbeeffb48 100644
--- a/pkgs/by-name/_7/_7zz/package.nix
+++ b/pkgs/by-name/_7/_7zz/package.nix
@@ -178,5 +178,11 @@ stdenv.mkDerivation (finalAttrs: {
     ];
     platforms = with lib.platforms; unix ++ windows;
     mainProgram = "7zz";
+    identifiers.cpeParts = {
+      vendor = "7-zip";
+      product = "7-zip";
+      inherit (finalAttrs) version;
+      update = "*";
+    };
   };
 })
