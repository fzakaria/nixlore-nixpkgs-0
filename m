From: "Rine Amakawa" <Misaka13514@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] freerouting: add Misaka13514 to maintainers
Date: Thu, 30 Apr 2026 06:10:09 +0000
Message-ID: <514956.patch.2354eb762723@nixpkgs.nixlore.dev>
In-Reply-To: <514956@nixpkgs.nixlore.dev>
References: <514956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514956/commits/2354eb762723fa790b9337ebd11fc712b03cf77c
X-GitHub-Login: Misaka13514
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fr/freerouting/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/fr/freerouting/package.nix b/pkgs/by-name/fr/freerouting/package.nix
index 62a5892a5f93..9fde526a3fdb 100644
--- a/pkgs/by-name/fr/freerouting/package.nix
+++ b/pkgs/by-name/fr/freerouting/package.nix
@@ -74,7 +74,10 @@ stdenv.mkDerivation (finalAttrs: {
       Freerouting is an advanced autorouter for all PCB programs that support
       the standard Specctra or Electra DSN interface. '';
     license = lib.licenses.gpl3Only;
-    maintainers = with lib.maintainers; [ srounce ];
+    maintainers = with lib.maintainers; [
+      srounce
+      Misaka13514
+    ];
     platforms = with lib.platforms; linux ++ darwin;
     mainProgram = "freerouting";
   };
