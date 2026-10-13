From: "AlexAntonik" <antonikavv@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] iceshelf: fix license
Date: Tue, 13 Oct 2026 13:25:22 +0000
Message-ID: <573599.patch.70bbd5c4f4b6@nixpkgs.nixlore.dev>
In-Reply-To: <573599@nixpkgs.nixlore.dev>
References: <573599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573599/commits/70bbd5c4f4b604b0ef97269c711afd98c30abeff
X-GitHub-Login: AlexAntonik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: AlexAntonik <antonikavv@gmail.com>
---
 pkgs/by-name/ic/iceshelf/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ic/iceshelf/package.nix b/pkgs/by-name/ic/iceshelf/package.nix
index 67de9f0768ae..a07785049428 100644
--- a/pkgs/by-name/ic/iceshelf/package.nix
+++ b/pkgs/by-name/ic/iceshelf/package.nix
@@ -41,7 +41,7 @@ python3Packages.buildPythonApplication {
 
   meta = {
     description = "Simple tool to allow storage of signed, encrypted, incremental backups using Amazon's Glacier storage";
-    license = lib.licenses.lgpl2;
+    license = lib.licenses.gpl2Plus;
     homepage = "https://github.com/mrworf/iceshelf";
     maintainers = with lib.maintainers; [ mmahut ];
     mainProgram = "iceshelf";
