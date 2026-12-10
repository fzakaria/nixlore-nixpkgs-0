From: "emilylange" <git@emilylange.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] forgejo-lts: 15.0.12 -> 15.0.13
Date: Thu, 10 Dec 2026 16:35:36 +0000
Message-ID: <600409.patch.9125ab6bcb74@nixpkgs.nixlore.dev>
In-Reply-To: <600409@nixpkgs.nixlore.dev>
References: <600409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600409/commits/9125ab6bcb74a7f5113296f19e090f16ba33250d
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://codeberg.org/forgejo/forgejo/releases/tag/v15.0.13

(cherry picked from commit f93536dc815a2756c0b7347e3b23cf5639666782)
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
