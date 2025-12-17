From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers: remove cig0
Date: Wed, 17 Dec 2025 01:32:26 +0000
Message-ID: <471521.patch.2ab413940600@nixpkgs.nixlore.dev>
In-Reply-To: <471521@nixpkgs.nixlore.dev>
References: <471521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471521/commits/2ab4139406003e23caddc29998965b3279eb24b3
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix       | 7 -------
 pkgs/by-name/no/notesnook/package.nix | 1 -
 2 files changed, 8 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 643a2b49faba..de00af8965c9 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -4843,13 +4843,6 @@
     github = "Ciflire";
     githubId = 39668077;
   };
-  cig0 = {
-    name = "Martín Cigorraga";
-    email = "cig0.github@gmail.com";
-    github = "cig0";
-    githubId = 394089;
-    keys = [ { fingerprint = "1828 B459 DB9A 7EE2 03F4 7E6E AFBE ACC5 5D93 84A0"; } ];
-  };
   cigrainger = {
     name = "Christopher Grainger";
     email = "chris@amplified.ai";
diff --git a/pkgs/by-name/no/notesnook/package.nix b/pkgs/by-name/no/notesnook/package.nix
index 0d4f5d1170ba..582e567759bf 100644
--- a/pkgs/by-name/no/notesnook/package.nix
+++ b/pkgs/by-name/no/notesnook/package.nix
@@ -50,7 +50,6 @@ let
     homepage = "https://notesnook.com";
     license = lib.licenses.gpl3Only;
     maintainers = with lib.maintainers; [
-      cig0
       keysmashes
     ];
     platforms = [
