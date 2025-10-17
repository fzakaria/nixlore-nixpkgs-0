From: =?utf-8?q?Carlos_Tom=C3=A9_Corti=C3=B1as?= <carlos.tome.cortinas@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/11] Add myself as a maintainer
Date: Fri, 17 Oct 2025 15:30:52 +0000
Message-ID: <452961.patch.fc65416f4158@nixpkgs.nixlore.dev>
In-Reply-To: <452961@nixpkgs.nixlore.dev>
References: <452961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452961/commits/fc65416f415828eeca02c1a272725937cf97677d
X-GitHub-Login: carlostome
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/agda/override-with-backend.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/tests/agda/override-with-backend.nix b/nixos/tests/agda/override-with-backend.nix
index 2bf9031a59ec..429aafd21ed3 100644
--- a/nixos/tests/agda/override-with-backend.nix
+++ b/nixos/tests/agda/override-with-backend.nix
@@ -24,9 +24,9 @@ let
 in
 {
   name = "agda-trivial-backend";
-  meta = {
+  meta = with pkgs.lib.maintainers; {
     maintainers = [
-      # FIXME
+      carlostome
     ];
   };
 
