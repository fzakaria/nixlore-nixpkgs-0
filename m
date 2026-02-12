From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] postgresql: change source back to tags
Date: Thu, 12 Feb 2026 11:22:45 +0000
Message-ID: <489764.patch.77867fbc7bd1@nixpkgs.nixlore.dev>
In-Reply-To: <489764@nixpkgs.nixlore.dev>
References: <489764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489764/commits/77867fbc7bd1ea1da755970b014faec5ceba2d89
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The tags for the recent minor version releases have now been pushed.
---
 pkgs/servers/sql/postgresql/14.nix | 3 +--
 pkgs/servers/sql/postgresql/15.nix | 3 +--
 pkgs/servers/sql/postgresql/16.nix | 3 +--
 pkgs/servers/sql/postgresql/17.nix | 3 +--
 pkgs/servers/sql/postgresql/18.nix | 3 +--
 5 files changed, 5 insertions(+), 10 deletions(-)

diff --git a/pkgs/servers/sql/postgresql/14.nix b/pkgs/servers/sql/postgresql/14.nix
index 550f9747a66f..283873a2485f 100644
--- a/pkgs/servers/sql/postgresql/14.nix
+++ b/pkgs/servers/sql/postgresql/14.nix
@@ -1,7 +1,6 @@
 import ./generic.nix {
   version = "14.21";
-  # rev = "refs/tags/REL_14_21";
-  rev = "eb788b43371849237c61ba2747fc11e96c08d861";
+  rev = "refs/tags/REL_14_21";
   hash = "sha256-9uG32BVzXOL2yAJmFVkIvEZJrmI5ToL7ojtivWmufL8=";
   muslPatches = {
     disable-test-collate-icu-utf8 = {
diff --git a/pkgs/servers/sql/postgresql/15.nix b/pkgs/servers/sql/postgresql/15.nix
index 50877491601d..bb0043b7d2a9 100644
--- a/pkgs/servers/sql/postgresql/15.nix
+++ b/pkgs/servers/sql/postgresql/15.nix
@@ -1,7 +1,6 @@
 import ./generic.nix {
   version = "15.16";
-  # rev = "refs/tags/REL_15_16";
-  rev = "78bc85dd4455c302c345c550e0628a1522df108d";
+  rev = "refs/tags/REL_15_16";
   hash = "sha256-ju/KkeBOumYHCarhqNA8jq+ceUo4y8g/SzjAMWm80ak=";
   muslPatches = {
     dont-use-locale-a = {
diff --git a/pkgs/servers/sql/postgresql/16.nix b/pkgs/servers/sql/postgresql/16.nix
index 13ab44599795..56176de6f674 100644
--- a/pkgs/servers/sql/postgresql/16.nix
+++ b/pkgs/servers/sql/postgresql/16.nix
@@ -1,7 +1,6 @@
 import ./generic.nix {
   version = "16.12";
-  # rev = "refs/tags/REL_16_12";
-  rev = "e15d96551f9760e62888b5082ad050329c1c4cdf";
+  rev = "refs/tags/REL_16_12";
   hash = "sha256-1jkVElZTtp60Jgl5RyPT+8lalDYtjRDe9MxO3KMYJmU=";
   muslPatches = {
     dont-use-locale-a = {
diff --git a/pkgs/servers/sql/postgresql/17.nix b/pkgs/servers/sql/postgresql/17.nix
index 1c5f4dc98948..b6419a41a48d 100644
--- a/pkgs/servers/sql/postgresql/17.nix
+++ b/pkgs/servers/sql/postgresql/17.nix
@@ -1,7 +1,6 @@
 import ./generic.nix {
   version = "17.8";
-  # rev = "refs/tags/REL_17_8";
-  rev = "6af885119b52a2a6229959670ba3ae5e36bf9806";
+  rev = "refs/tags/REL_17_8";
   hash = "sha256-4lV1/xRmMsc5rgY3RB6WMigTXHgHjh9bmR6nzL82Rs4=";
   muslPatches = {
     dont-use-locale-a = {
diff --git a/pkgs/servers/sql/postgresql/18.nix b/pkgs/servers/sql/postgresql/18.nix
index a5bca108217a..22b652ca1c07 100644
--- a/pkgs/servers/sql/postgresql/18.nix
+++ b/pkgs/servers/sql/postgresql/18.nix
@@ -1,7 +1,6 @@
 import ./generic.nix {
   version = "18.2";
-  # rev = "refs/tags/REL_18_2";
-  rev = "5a461dc4dbf72a1ec281394a76eb36d68cbdd935";
+  rev = "refs/tags/REL_18_2";
   hash = "sha256-cvBXxA7/kEwDGxFv/YoZCIh17jzUujrCtfKAmtSxKTw=";
   muslPatches = {
     dont-use-locale-a = {
