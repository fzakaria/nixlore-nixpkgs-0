From: "Bart Oostveen" <bart@bartoostveen.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/tests/matrix-continuwuity: add bartoostveen as a maintainer
Date: Fri, 10 Jul 2026 17:30:40 +0000
Message-ID: <540449.patch.91bc748a73e6@nixpkgs.nixlore.dev>
In-Reply-To: <540449@nixpkgs.nixlore.dev>
References: <540449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540449/commits/91bc748a73e6b14f74e69af75c6701c664314029
X-GitHub-Login: bartoostveen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/matrix/continuwuity.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/tests/matrix/continuwuity.nix b/nixos/tests/matrix/continuwuity.nix
index 91571301661a..80c46fb21362 100644
--- a/nixos/tests/matrix/continuwuity.nix
+++ b/nixos/tests/matrix/continuwuity.nix
@@ -101,6 +101,7 @@ in
   '';
 
   meta.maintainers = with lib.maintainers; [
+    bartoostveen
     nyabinary
     snaki
   ];
