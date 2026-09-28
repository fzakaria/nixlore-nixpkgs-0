From: "Bart Oostveen" <bart@bartoostveen.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/16] nixos/tests/matrix-continuwuity: add bartoostveen as a maintainer
Date: Mon, 28 Sep 2026 08:07:35 +0000
Message-ID: <567772.patch.0afe6913a890@nixpkgs.nixlore.dev>
In-Reply-To: <567772@nixpkgs.nixlore.dev>
References: <567772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567772/commits/0afe6913a8909bd19220ab8f6819ebb157f421f6
X-GitHub-Login: bartoostveen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 91bc748a73e6b14f74e69af75c6701c664314029)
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
