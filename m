From: "Victor Engmark" <victor@engmark.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixosTests.man: Use non-deprecated option
Date: Thu, 26 Nov 2026 18:42:48 +0000
Message-ID: <593760.patch.83c722707666@nixpkgs.nixlore.dev>
In-Reply-To: <593760@nixpkgs.nixlore.dev>
References: <593760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593760/commits/83c722707666c399ff34aca9b3b4fe6172a842a5
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/man.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/tests/man.nix b/nixos/tests/man.nix
index 69881acac0f7..2d67732cca24 100644
--- a/nixos/tests/man.nix
+++ b/nixos/tests/man.nix
@@ -23,7 +23,7 @@ let
       dev.enable = true;
       man = {
         enable = true;
-        generateCaches = true;
+        cache.enable = true;
       }
       // lib.listToAttrs (
         map (impl: {
