From: "emilylange" <git@emilylange.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 024/100] forgejo-lts: 15.0.12 -> 15.0.13
Date: Thu, 10 Dec 2026 17:36:22 +0000
Message-ID: <600436.patch.5fdd27cf2ad8@nixpkgs.nixlore.dev>
In-Reply-To: <600436@nixpkgs.nixlore.dev>
References: <600436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600436/commits/5fdd27cf2ad81991ca1eecb38242aea473668c66
X-GitHub-Login: bfortz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://codeberg.org/forgejo/forgejo/releases/tag/v15.0.13
---
 pkgs/by-name/fo/forgejo/lts.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/fo/forgejo/lts.nix b/pkgs/by-name/fo/forgejo/lts.nix
index 5cea6926f9a2..79be24e00100 100644
--- a/pkgs/by-name/fo/forgejo/lts.nix
+++ b/pkgs/by-name/fo/forgejo/lts.nix
@@ -1,8 +1,8 @@
 import ./generic.nix {
-  version = "15.0.12";
-  hash = "sha256-XWypBkRS4TbzT5pvXR5OPUdnx5JYJvUzzBBFCoe74iI=";
-  npmDepsHash = "sha256-5SKoF4RUhKHfUbhdb6LLJCH7FHLmfM/OjOdSsCrGvGU=";
-  vendorHash = "sha256-U6lkU2dI2/+8lrlGIU9T/E+HEl7VacpO1zUQdUuIIi8=";
+  version = "15.0.13";
+  hash = "sha256-RGUetq1pFH56LVjHT4F5gzDNAX7T4IPUea7zKi3fEKI=";
+  npmDepsHash = "sha256-WEEIcmv844ekkBvoEgKqEtbo310H151nWzzsuu1XT/Q=";
+  vendorHash = "sha256-XRIv7DUvqpDnLLEobMxbNIEKDMZdd74QQATK1hJtyeM=";
   lts = true;
   nixUpdateExtraArgs = [
     "--override-filename"
