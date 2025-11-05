From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixosTests.forgejo: Adopt by forgejo team
Date: Wed, 05 Nov 2025 18:00:12 +0000
Message-ID: <458892.patch.078dd5303a30@nixpkgs.nixlore.dev>
In-Reply-To: <458892@nixpkgs.nixlore.dev>
References: <458892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458892/commits/078dd5303a3075363b5f5c78ce221d1861f17489
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/forgejo.nix | 6 +-----
 1 file changed, 1 insertion(+), 5 deletions(-)

diff --git a/nixos/tests/forgejo.nix b/nixos/tests/forgejo.nix
index cbf5df3f9060..3574b93edec5 100644
--- a/nixos/tests/forgejo.nix
+++ b/nixos/tests/forgejo.nix
@@ -31,11 +31,7 @@ let
 
     {
       name = "forgejo-${type}";
-      meta.maintainers = with lib.maintainers; [
-        bendlas
-        emilylange
-        tebriel
-      ];
+      meta.maintainers = lib.teams.forgejo.members;
 
       nodes = {
         server =
