From: "AlexAntonik" <antonikavv@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] simavr: fix license
Date: Fri, 02 Oct 2026 17:50:03 +0000
Message-ID: <569527.patch.7ed63f4a8b0e@nixpkgs.nixlore.dev>
In-Reply-To: <569527@nixpkgs.nixlore.dev>
References: <569527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569527/commits/7ed63f4a8b0ebbf62d2269084e3dcded68be0e69
X-GitHub-Login: AlexAntonik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: AlexAntonik <antonikavv@gmail.com>
---
 pkgs/development/tools/simavr/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/simavr/default.nix b/pkgs/development/tools/simavr/default.nix
index 2fff1584528f..2b6875739a88 100644
--- a/pkgs/development/tools/simavr/default.nix
+++ b/pkgs/development/tools/simavr/default.nix
@@ -68,7 +68,7 @@ stdenv.mkDerivation rec {
     description = "Lean and mean Atmel AVR simulator";
     mainProgram = "simavr";
     homepage = "https://github.com/buserror/simavr";
-    license = lib.licenses.gpl3;
+    license = lib.licenses.gpl3Plus;
     platforms = lib.platforms.unix;
 
     maintainers = with lib.maintainers; [
