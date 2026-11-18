From: "emilylange" <git@emilylange.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] forgejo-lts: 15.0.11 -> 15.0.12
Date: Wed, 18 Nov 2026 19:09:56 +0000
Message-ID: <590027.patch.a710376e9d8d@nixpkgs.nixlore.dev>
In-Reply-To: <590027@nixpkgs.nixlore.dev>
References: <590027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590027/commits/a710376e9d8d4ba40da8daa4a9f7d409f7be566f
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://codeberg.org/forgejo/forgejo/releases/tag/v15.0.12

(cherry picked from commit 07e5b94bc4e080275c292ab403b7570ff8575048)
---
 pkgs/by-name/fo/forgejo/lts.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/fo/forgejo/lts.nix b/pkgs/by-name/fo/forgejo/lts.nix
index 0008aa931127..5cea6926f9a2 100644
--- a/pkgs/by-name/fo/forgejo/lts.nix
+++ b/pkgs/by-name/fo/forgejo/lts.nix
@@ -1,8 +1,8 @@
 import ./generic.nix {
-  version = "15.0.11";
-  hash = "sha256-Y7bJri8fu16ETNxvo21t1kAtomeXZcsd1nV6ATBQBvE=";
-  npmDepsHash = "sha256-B8npL45uJlj6oD6C/MYsu1KRyT9UgOYp1Jg9/xZRqtQ=";
-  vendorHash = "sha256-tIQmzsPVf5Ka3LmJJxlju750Ja1BKN3JX+8HRyjze+0=";
+  version = "15.0.12";
+  hash = "sha256-XWypBkRS4TbzT5pvXR5OPUdnx5JYJvUzzBBFCoe74iI=";
+  npmDepsHash = "sha256-5SKoF4RUhKHfUbhdb6LLJCH7FHLmfM/OjOdSsCrGvGU=";
+  vendorHash = "sha256-U6lkU2dI2/+8lrlGIU9T/E+HEl7VacpO1zUQdUuIIi8=";
   lts = true;
   nixUpdateExtraArgs = [
     "--override-filename"
