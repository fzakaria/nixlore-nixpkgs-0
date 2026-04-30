From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 30/53] haven: update GitHub owner name
Date: Thu, 30 Apr 2026 00:12:39 +0000
Message-ID: <514908.patch.c64a04e384e7@nixpkgs.nixlore.dev>
In-Reply-To: <514908@nixpkgs.nixlore.dev>
References: <514908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514908/commits/c64a04e384e718be38face58e44ed6400c499072
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ha/haven/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ha/haven/package.nix b/pkgs/by-name/ha/haven/package.nix
index 1d972e5d73ec..a4ca107e6aeb 100644
--- a/pkgs/by-name/ha/haven/package.nix
+++ b/pkgs/by-name/ha/haven/package.nix
@@ -9,7 +9,7 @@ buildGoModule (finalAttrs: {
   version = "1.2.2";
 
   src = fetchFromGitHub {
-    owner = "bitvora";
+    owner = "barrydeen";
     repo = "haven";
     tag = "v${finalAttrs.version}";
     hash = "sha256-gpfTgaO3VK65GBy/W/rR8181yHlvgTx9UyWReo7s2gQ=";
@@ -25,8 +25,8 @@ buildGoModule (finalAttrs: {
 
   meta = {
     description = "High Availability Vault for Events on Nostr";
-    homepage = "https://github.com/bitvora/haven";
-    changelog = "https://github.com/bitvora/haven/releases/tag/v${finalAttrs.version}";
+    homepage = "https://github.com/barrydeen/haven";
+    changelog = "https://github.com/barrydeen/haven/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ felixzieger ];
     mainProgram = "haven";
